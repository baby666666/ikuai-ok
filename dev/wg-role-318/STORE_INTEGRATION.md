# Role-store integration boundaries

The existing 4.0.318 role planner is now connected to a transactional SQLite
store. It preserves the native 10-column peer table and uses the separate
nr318_wg_roles table. A request includes the original peer/interface identity,
address and role, so a stale editor cannot modify a recycled peer ID. The
candidate is validated before the fence, read back after the write, and applied
through mandatory lifecycle callbacks before committing. Failed apply rolls
back the role change; a failed commit or release requires reconciliation from
the committed database while the interface remains fenced.

Host regression: 32 checks passed on 2026-12-07 using the actual CREATE TABLE
statements from the supplied 4.0.318 /etc/defaults/config_db.conf and real SQLite
through the host-only FFI test adapter. Network lifecycle callbacks are simulated.
This is not a kernel traffic test. Re-run:
  python3 dev/wg-role-318/host-test/run.py --schema /path/to/config_db.conf

Do not deploy this module as a native API or call it on a production database.
The caller must hold the native WG lock, provide a fail-closed fence that covers
the whole affected interface, apply the complete plan without querying a
different database connection for uncommitted data, and verify the actual
kernel state. Release must be atomic or fail closed. If any phase fails, reconcile
from committed state before removing the fence. Existing native mutation,
import/restore, reboot, monitor, role UI and exit registration hooks remain
unconnected. No new firmware has been built.
