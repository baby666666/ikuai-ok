-- 4.0.318 compatibility adapter for NativeRouting device roles.
-- A pure planner. The caller must hold the native WG configuration lock and
-- fence affected interfaces before changing live peer configuration.
local M={}
local function err(s) return nil,s end
local function valid_name(s) return type(s)=='string' and s:match('^wg%d+$') and #s<=12 end
local function host(s)
 if type(s)~='string' then return end
 local a,b,c,d,mask=s:match('^(%d+)%.(%d+)%.(%d+)%.(%d+)/(%d+)$')
 if not a then a,b,c,d=s:match('^(%d+)%.(%d+)%.(%d+)%.(%d+)$');mask='32' end
 if not a or mask~='32' then return end
 local vals={a,b,c,d};local n=0
 for _,v in ipairs(vals) do
  local x=tonumber(v);if x>255 or tostring(x)~=v then return end;n=n*256+x
 end
 if n==0 or n>=3758096384 or tonumber(a)==127 then return end
 return table.concat(vals,'.')..'/32',n
end
local function key(s)
 return type(s)=='string' and #s==44 and s:match('^[A-Za-z0-9+/]+=$')~=nil
end
function M.plan(interfaces,peers,roles)
 local names,byid,counts,selected={}, {}, {}, {}
 for _,w in ipairs(interfaces) do
  if names[w.name] then return err('duplicate interface') end
  names[w.name]=w
 end
 for _,p in ipairs(peers) do
  if byid[p.id] then return err('duplicate peer id') end
  byid[p.id]=p;counts[p.interface]=(counts[p.interface] or 0)+1
 end
 local direction,entries,exit_tables={}, {}, {}
 for _,r in ipairs(roles) do
  local p=byid[r.peer_id]
  if not p or p.interface~=r.interface or p.peer_publickey~=r.peer_publickey then return err('stale role identity') end
  local w=names[p.interface]
  if not w or w.local_publickey~=r.interface_publickey or not key(w.local_publickey) or not key(p.peer_publickey) or not valid_name(p.interface) then return err('invalid interface identity') end
  if selected[p.id] then return err('duplicate role') end
  selected[p.id]=true
  local mode=r.native_role
  if mode~='access' and mode~='lend' and mode~='both' then return err('invalid role') end
  local addr=host(p.allowips)
  if not addr then return err('explicit role requires one IPv4 host') end
  if r.peer_address~=addr then return err('stale peer address') end
  local exit=mode~='access'
  if exit and counts[p.interface]~=1 then return err('exit must use a dedicated interface') end
  if mode=='lend' and (not tonumber(p.keepalive) or tonumber(p.keepalive)<=0) then return err('lend requires keepalive') end
  if (p.enabled~='yes' and p.enabled~='no') or (w.enabled~='yes' and w.enabled~='no') then return err('invalid enabled state') end
  if p.enabled=='yes' and w.enabled=='yes' then
   -- Reference NativeRouting stores the authenticated host address separately
   -- from the 0/0 cryptokey route used to receive arbitrary Internet replies.
   entries[#entries+1]={peer_id=p.id,interface=p.interface,role=mode,host=addr,allowedips=exit and '0.0.0.0/0' or addr,main_route=addr,exit=exit}
   direction[#direction+1]=p.interface..' '..mode..' '..addr
   if exit then exit_tables[#exit_tables+1]=p.interface end
  end
 end
 table.sort(direction);table.sort(exit_tables);table.sort(entries,function(a,b)return a.peer_id<b.peer_id end)
 return {entries=entries,direction=direction,exit_tables=exit_tables}
end
return M
