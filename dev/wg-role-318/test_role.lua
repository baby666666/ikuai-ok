local M=dofile(arg[1]);local n=0
local function check(v,m) assert(v,m);n=n+1 end
local function fixture()
 local key1=string.rep('A',43)..'=';local key2=string.rep('B',43)..'='
 local w={{id=1,name='wg1',enabled='yes',local_publickey=key1}}
 local p={{id=2,interface='wg1',enabled='yes',peer_publickey=key2,allowips='10.100.1.2/32',keepalive=25}}
 local r={{peer_id=2,interface='wg1',peer_publickey=key2,interface_publickey=key1,peer_address='10.100.1.2/32',native_role='both'}}
 return w,p,r
end
for _,mode in ipairs{'access','lend','both'} do
 local w,p,r=fixture();r[1].native_role=mode;local q=assert(M.plan(w,p,r))
 check(q.entries[1].allowedips==(mode=='access' and '10.100.1.2/32' or '0.0.0.0/0'),'cryptokey route')
 check(q.entries[1].main_route=='10.100.1.2/32','no main default')
 check(q.direction[1]=='wg1 '..mode..' 10.100.1.2/32','reference direction format')
 check(#q.exit_tables==(mode=='access' and 0 or 1),'separate exit table')
end
local invalid={
 function(w,p,r) r[1].native_role='invalid' end,
 function(w,p,r) p[1].allowips='10.100.1.2/24' end,
 function(w,p,r) p[1].allowips='0.0.0.0/0' end,
 function(w,p,r) p[1].allowips='010.100.1.2/32' end,
 function(w,p,r) p[1].allowips='10.100.1.2/32,10.100.1.3/32' end,
 function(w,p,r) p[1].allowips='10.100.1.3/32' end,
 function(w,p,r) p[1].peer_publickey=string.rep('C',43)..'=' end,
 function(w,p,r) w[1].local_publickey=string.rep('D',43)..'=' end,
 function(w,p,r) p[1].id=99 end,
 function(w,p,r) r[1].interface='wg2' end,
 function(w,p,r) p[2]={id=3,interface='wg1',enabled='no'} end,
 function(w,p,r) r[1].native_role='lend';p[1].keepalive=0 end,
 function(w,p,r) p[1].enabled='maybe' end,
 function(w,p,r) r[2]=r[1] end,
}
for _,f in ipairs(invalid) do local w,p,r=fixture();f(w,p,r);check(not M.plan(w,p,r),'reject invalid or stale role') end
for _,x in ipairs{'peer','interface'} do local w,p,r=fixture();if x=='peer' then p[1].enabled='no' else w[1].enabled='no' end;local q=assert(M.plan(w,p,r));check(#q.entries==0 and #q.direction==0 and #q.exit_tables==0,'disabled not active') end
local w,p,r=fixture();check(#assert(M.plan(w,p,{})).entries==0,'legacy unchanged');r[1].native_role='access';p[2]={id=3,interface='wg1',enabled='yes'};check(#assert(M.plan(w,p,r)).entries==1,'shared access allowed')
print('WG_ROLE_318_PASS',n)
