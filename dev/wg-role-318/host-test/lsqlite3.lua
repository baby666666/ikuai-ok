-- Host-test shim using the real SQLite C API via texlua FFI. Not shipped on router.
local ffi=require('ffi')
ffi.cdef[[
typedef struct sqlite3 sqlite3; typedef struct sqlite3_stmt sqlite3_stmt;
int sqlite3_open(const char*,sqlite3**); int sqlite3_close(sqlite3*);
int sqlite3_exec(sqlite3*,const char*,void*,void*,void*);
int sqlite3_busy_timeout(sqlite3*,int); const char*sqlite3_errmsg(sqlite3*);
int sqlite3_prepare_v2(sqlite3*,const char*,int,sqlite3_stmt**,void*);
int sqlite3_finalize(sqlite3_stmt*);int sqlite3_step(sqlite3_stmt*);
int sqlite3_bind_int64(sqlite3_stmt*,int,long long);
int sqlite3_bind_text(sqlite3_stmt*,int,const char*,int,void*);
int sqlite3_column_count(sqlite3_stmt*); const char*sqlite3_column_name(sqlite3_stmt*,int);
int sqlite3_column_type(sqlite3_stmt*,int);long long sqlite3_column_int64(sqlite3_stmt*,int);
const char*sqlite3_column_text(sqlite3_stmt*,int);
]]
local C=ffi.load('libsqlite3.so.0');local M={OK=0,DONE=101}
function M.open(path)
 local ptr=ffi.new('sqlite3*[1]');assert(C.sqlite3_open(path,ptr)==0)
 local db={ptr=ptr[0]}
 function db:close()return C.sqlite3_close(self.ptr)end
 function db:exec(sql)return C.sqlite3_exec(self.ptr,sql,nil,nil,nil)end
 function db:busy_timeout(ms)return C.sqlite3_busy_timeout(self.ptr,ms)end
 function db:errmsg()return ffi.string(C.sqlite3_errmsg(self.ptr))end
 function db:prepare(sql)
  local p=ffi.new('sqlite3_stmt*[1]');if C.sqlite3_prepare_v2(self.ptr,sql,-1,p,nil)~=0 then return nil end
  local st={ptr=p[0],refs={}}
  function st:bind_values(...)
   for i=1,select('#',...) do local v=select(i,...);local rc
    if type(v)=='number' then rc=C.sqlite3_bind_int64(self.ptr,i,v)
    else self.refs[i]=v;rc=C.sqlite3_bind_text(self.ptr,i,v,#v,nil) end
    if rc~=0 then return rc end
   end
   return 0
  end
  function st:step()return C.sqlite3_step(self.ptr)end
  function st:finalize()return C.sqlite3_finalize(self.ptr)end
  function st:nrows()
   return function()
    local rc=self:step();if rc==101 then return nil end;assert(rc==100,db:errmsg())
    local row={};for i=0,C.sqlite3_column_count(self.ptr)-1 do
     local name=ffi.string(C.sqlite3_column_name(self.ptr,i));local t=C.sqlite3_column_type(self.ptr,i)
     if t==1 then row[name]=tonumber(C.sqlite3_column_int64(self.ptr,i)) elseif t~=5 then row[name]=ffi.string(C.sqlite3_column_text(self.ptr,i))end
    end
    return row
   end
  end
  return st
 end
 return db
end
return M
