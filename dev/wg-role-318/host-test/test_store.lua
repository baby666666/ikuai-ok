local root=assert(arg[1]);package.path=root..'/host-test/?.lua;'..package.path
local sqlite=require('lsqlite3');local planner=dofile(root..'/wg_role_318.lua');local store=dofile(root..'/role_store.lua')
local db=assert(sqlite.open(assert(arg[2])));local n=0
local function check(ok,label)assert(ok,label);n=n+1 end
local function sql(s)assert(db:exec(s)==0,db:errmsg())end
local function one(s)local st=assert(db:prepare(s));local result;for r in st:nrows()do result=r;break end;assert(st:finalize()==0);return result end
local key1=string.rep('A',43)..'=';local key2=string.rep('B',43)..'='
local function reset()
 sql('delete from nr318_wg_roles;delete from wireguard_peers;delete from wireguard;')
 sql("insert into wireguard(id,name,enabled,local_publickey) values(1,'wg1','yes','"..key1.."');")
 sql("insert into wireguard_peers values(2,'yes','','wg1','"..key2.."','','10.100.1.2/32','',NULL,25);")
end
local function saved()local r=one('select native_role from nr318_wg_roles where peer_id=2');return r and r.native_role or ''end
local function change(old,new,fail,patch)
 local calls={};local req={peer_id=2,interface='wg1',peer_publickey=key2,interface_publickey=key1,peer_address='10.100.1.2/32',expected_role=old,role=new}
 for k,v in pairs(patch or {})do req[k]=v end
 local hooks={fence=function(scope)calls[#calls+1]='fence';assert(scope=='wg1');return fail~='fence' end,
 apply=function(plan,oldplan,scope)calls[#calls+1]='apply';assert(scope=='wg1');assert(saved()==new);if new~='' then assert(plan.entries[1].role==new);assert(plan.entries[1].allowedips==(new=='access' and req.peer_address or '0.0.0.0/0'));assert(plan.entries[1].main_route==req.peer_address)end;return fail~='apply' end,
 release=function(scope)calls[#calls+1]='release';assert(scope=='wg1');assert(saved()==new);return fail~='release' end}
 local ok,err,fenced=store.change(db,planner,req,hooks)
 return ok,err,fenced,table.concat(calls,',')
end
reset()
for _,r in ipairs{{'','access'},{'access','both'},{'both','lend'},{'lend',''}} do
 local ok,err,fenced,calls=change(r[1],r[2]);check(ok and not fenced and not err,'successful change');check(calls=='fence,apply,release','fenced order');check(saved()==r[2],'committed role')
end
for _,phase in ipairs{'fence','apply','release'}do
 reset();local ok,err,fenced,calls=change('','both',phase)
 check(not ok and err and fenced,'failed phase remains fenced')
 check(saved()==(phase=='release' and 'both' or ''),'correct committed or rolled back state')
 check(calls==({fence='fence',apply='fence,apply',release='fence,apply,release'})[phase],'no later phase after failure')
end
reset();for _,patch in ipairs{{expected_role='access'},{peer_publickey=key1},{interface_publickey=key2},{peer_address='10.100.1.3/32'},{interface='wg2'}}do
 local ok,err,fenced,calls=change('','both',nil,patch);check(not ok and not fenced and calls=='' and saved()=='','stale editor rejected before fence')
end
reset();sql("insert into wireguard_peers(id,interface,enabled) values(3,'wg1','no');")
local ok,err,fenced,calls=change('','both');check(not ok and not fenced and calls=='' and saved()=='','shared exit rejected')
reset();sql('update wireguard_peers set keepalive=0 where id=2');ok,err,fenced,calls=change('','lend');check(not ok and not fenced and calls=='','lend keepalive required')
reset();check(change('','both'),'set initial role');sql("update wireguard_peers set allowips='10.100.1.9/32' where id=2");ok,err,fenced,calls=change('both','access');check(not ok and not fenced and calls=='' and saved()=='both','stale saved identity rejected')
reset();local native=one("select count(*) as n from pragma_table_info('wireguard_peers')");check(native.n==10,'native positional schema unchanged')
check(db:close()==0,'database closed');print('WG_ROLE_STORE_PASS',n)
