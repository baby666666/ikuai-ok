-- Read a coherent snapshot of the actual 4.0.318 native tables; never write
-- config, alter routing tables or access private keys.
local module_path=arg[1] or '/usr/ikuai/script/wg_role_318.lua'
local planner=dofile(module_path)
local sqlite=require('lsqlite3')
local db=assert(sqlite.open(assert(arg[2]),sqlite.OPEN_READONLY))
db:busy_timeout(10000)
local function rows(sql)
 local stmt=assert(db:prepare(sql));local out={}
 for row in stmt:nrows() do out[#out+1]=row end
 assert(stmt:finalize()==sqlite.OK)
 return out
end
assert(db:exec('BEGIN')==sqlite.OK)
local w=rows('select id,name,enabled,local_publickey from wireguard order by id')
local p=rows('select id,interface,enabled,peer_publickey,allowips,keepalive from wireguard_peers order by id')
local r=rows('select peer_id,interface,peer_publickey,interface_publickey,peer_address,native_role from nr318_wg_roles order by peer_id')
assert(db:exec('COMMIT')==sqlite.OK);assert(db:close()==sqlite.OK)
local plan,why=planner.plan(w,p,r)
if not plan then io.stderr:write(why..'\n');os.exit(1) end
-- TSV, intentionally free of all key fields. Consume only after fencing.
for _,e in ipairs(plan.entries) do print(table.concat({'peer',e.peer_id,e.interface,e.role,e.host,e.allowedips,e.main_route},'\t')) end
for _,l in ipairs(plan.direction) do print('direction\t'..l) end
for _,t in ipairs(plan.exit_tables) do print('exit-table\t'..t) end
