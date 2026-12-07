-- Side table avoids changing the positional INSERT contract of native 4.0.318.
-- Do not apply to production until fenced mutation and backup/restore hooks
-- are connected. This schema is used by the development role planner.
CREATE TABLE IF NOT EXISTS nr318_wg_roles (
 peer_id INTEGER PRIMARY KEY,
 interface TEXT NOT NULL,
 peer_publickey TEXT NOT NULL,
 interface_publickey TEXT NOT NULL,
 peer_address TEXT NOT NULL,
 native_role TEXT NOT NULL CHECK(native_role IN ('access','lend','both'))
);
