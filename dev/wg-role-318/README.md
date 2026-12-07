# NativeRouting WG role port (development only)

Target: native 4.0.318, Build202611301429. Reference: test v1.0 AI rebuild archive (SHA256 e5143e12fbc8eaccaeab89fae07b36c3b68714ccb19d74975b49d078e4ff40c5).

Implemented:
- role_schema.sql: separate metadata table; native positional INSERT contracts remain unchanged.
- read_snapshot.lua: read-only coherent SQLite snapshot; no private keys in output.
- wg_role_318.lua: map access/lend/both to reference direction records, authenticated host routes, runtime cryptokey routes and exit table intents. Reject stale device identity, invalid roles and shared exit interfaces.
- test_role.lua: 30 checks passed locally using texlua.
- Reference direction script consumed the planner output in a mocked IPv4/IPv6 firewall harness (18 assertions passed).
- SQLite migration was checked against the three actual CREATE TABLE statements extracted from the supplied 4.0.318 rootfs. The native positional peer INSERT remains valid after two migration executions; invalid role is rejected.

Do not deploy or enable these modules yet. There is no native WG mutation hook, automatic role migration, export/import persistence, UI role selection, or live routing table registration in this patch. A stale role is rejected rather than silently treated as an unrestricted legacy peer. Before enabling this feature, integrate the original before/after fence and refresh lifecycle with native locking, peer updates, restart and import/restore, including detection of native firewall resets. Validate actual packet paths and both permitted and forbidden directions on an isolated 4.0.318 VM. Keep existing firmware signature, authorization and application-store verification unchanged.

No installable firmware or production settings were modified.
