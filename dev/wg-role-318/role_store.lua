-- Transactional 4.0.318 role store. Does not change native peer columns.
-- Development module: requires a caller that owns the native WG lock and
-- supplies verified fence/apply/release callbacks. No network commands here.
local M={}
local sqlite=require('lsqlite3')
local function rows(db,sql,...)
 local stmt=assert(db:prepare(sql));local out={}
 local ok,why=pcall(function(...)
  if select('#',...)>0 then assert(stmt:bind_values(...)==sqlite.OK) end
  for row in stmt:nrows() do out[#out+1]=row end
 end,...)
 local rc=stmt:finalize();assert(ok,why);assert(rc==sqlite.OK)
 return out
end
local function execute(db,sql,...)
 local stmt=assert(db:prepare(sql));local ok,why=pcall(function(...)
  if select('#',...)>0 then assert(stmt:bind_values(...)==sqlite.OK) end
  assert(stmt:step()==sqlite.DONE,db:errmsg())
 end,...)
 local rc=stmt:finalize();assert(ok,why);assert(rc==sqlite.OK)
end
local function snapshot(db,planner)
 local w=rows(db,'select id,name,enabled,local_publickey from wireguard order by id')
 local p=rows(db,'select id,interface,enabled,peer_publickey,allowips,keepalive from wireguard_peers order by id')
 local r=rows(db,'select peer_id,interface,peer_publickey,interface_publickey,peer_address,native_role from nr318_wg_roles order by peer_id')
 local plan,why=planner.plan(w,p,r);assert(plan,why)
 return plan,w,p,r
end
-- Only canonical host text is saved. The reference planner validates the
-- address and role again against the full candidate snapshot.
local function host(v)
 assert(type(v)=='string','missing peer address')
 if v:match('^%d+%.%d+%.%d+%.%d+$') then return v..'/32' end
 return v
end
local function find(rows,k,v)
 for _,row in ipairs(rows) do if row[k]==v then return row end end
end
-- The role editor must send its original identity, address and role. This
-- prevents a stale page or recycled numeric ID from editing another peer.
-- hooks.fence(interface) blocks both directions before the database write.
-- hooks.apply(plan) must install the complete validated plan and verify it.
-- hooks.release(interface) must remove only the temporary fence after success.
-- hooks are mandatory; failure after fencing leaves it in place, never thaw.
function M.change(db,planner,request,hooks)
 assert(type(hooks)=='table' and type(hooks.fence)=='function' and type(hooks.apply)=='function' and type(hooks.release)=='function','verified lifecycle hooks required')
 assert(type(request)=='table' and type(request.peer_id)=='number' and request.peer_id>0 and request.peer_id%1==0,'invalid peer id')
 assert(request.role=='access' or request.role=='lend' or request.role=='both' or request.role=='','invalid requested role')
 assert(request.expected_role=='access' or request.expected_role=='lend' or request.expected_role=='both' or request.expected_role=='','original role required')
 db:busy_timeout(10000)
 if db:exec('BEGIN IMMEDIATE')~=sqlite.OK then return nil,'database busy',false end
 local fenced,committed,scope=false,false,nil
 local ok,why=pcall(function()
  local old,w,p,r=snapshot(db,planner)
  local peer=assert(find(p,'id',request.peer_id),'peer not found')
  local iface=assert(find(w,'name',peer.interface),'interface not found')
  assert(type(peer.interface)=='string' and peer.interface:match('^wg%d+$') and #peer.interface<=12,'invalid interface')
  local saved=find(r,'peer_id',peer.id)
  assert((saved and saved.native_role or '')==request.expected_role,'stale role')
  assert(peer.interface==request.interface and peer.peer_publickey==request.peer_publickey and iface.local_publickey==request.interface_publickey and host(peer.allowips)==request.peer_address,'stale identity')
  scope=peer.interface
  -- Validate the proposed state before fencing or writing anything.
  local candidate={}
  for _,row in ipairs(r) do if row.peer_id~=peer.id then candidate[#candidate+1]=row end end
  local nextrole={peer_id=peer.id,interface=peer.interface,peer_publickey=peer.peer_publickey,interface_publickey=iface.local_publickey,peer_address=host(peer.allowips),native_role=request.role}
  if request.role~='' then candidate[#candidate+1]=nextrole end
  local plan,err=planner.plan(w,p,candidate);assert(plan,err)
  -- A failed fence call may have partially installed a fence; do not release.
  fenced=true;assert(hooks.fence(scope)==true,'fence failed')
  execute(db,'delete from nr318_wg_roles where peer_id=?',peer.id)
  if request.role~='' then
   execute(db,'insert into nr318_wg_roles(peer_id,interface,peer_publickey,interface_publickey,peer_address,native_role) values(?,?,?,?,?,?)',nextrole.peer_id,nextrole.interface,nextrole.peer_publickey,nextrole.interface_publickey,nextrole.peer_address,nextrole.native_role)
  end
  -- Re-read from the same transaction, never apply a stale proposed snapshot.
  local actual=snapshot(db,planner)
  assert(hooks.apply(actual,old,scope)==true,'runtime apply failed')
  assert(db:exec('COMMIT')==sqlite.OK,'database commit failed');committed=true
  assert(hooks.release(scope)==true,'fence release failed')
  fenced=false
 end)
 if not committed then db:exec('ROLLBACK') end
 if not ok then
  -- Do not disclose SQL or key material. Caller must reconcile a fenced
  -- interface from the committed DB before attempting another release.
  return nil,'role change failed; inspect saved state and runtime fence',fenced
 end
 return true,nil,false
end
return M
