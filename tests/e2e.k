import std;
import integration_matrix from "..";

fn main() {
    // 01: incremental sync with events and idle empty sync
    let r1 = integration_matrix::sync_room("!abc:kense.dev", 10, 13, 3, 200, 0);
    assert(r1.ok && r1.new_events == 3 && r1.next_batch == 13);
    let r0 = integration_matrix::sync_room("!abc:kense.dev", 13, 13, 0, 200, 0);
    assert(r0.ok && r0.new_events == 0 && r0.next_batch == 13);

    // 02: diagnostics for non-advancing batch with events, 429 limit, bad room_id
    let e1 = integration_matrix::sync_room("!abc:kense.dev", 10, 10, 2, 200, 0);
    assert(!e1.ok && e1.rc == 2 && integration_matrix::matrix_diagnostic(e1.rc) == "non_monotonic_sync_batch");
    let e2 = integration_matrix::sync_room("!abc:kense.dev", 10, 11, 1, 429, 2500);
    assert(!e2.ok && e2.rc == 3 && e2.retry_after_ms == 2500 && integration_matrix::matrix_diagnostic(e2.rc) == "m_limit_exceeded_429");
    let e3 = integration_matrix::sync_room("abc:kense.dev", 10, 11, 1, 200, 0);
    assert(!e3.ok && e3.rc == 1 && integration_matrix::matrix_diagnostic(e3.rc) == "invalid_matrix_room_id");

    // 03: isolated replay
    assert(integration_matrix::sync_room("!r1:m.org", 0, 1, 1, 200, 0).ok);
    print("E2E OK");
}
