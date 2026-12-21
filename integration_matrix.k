namespace integration_matrix;
import std;
import .internal.integration_matrix_core;

struct MatrixSyncResult {
    ok:             bool = false,
    rc:             i64  = 0,
    new_events:     i64  = 0,
    next_batch:     i64  = 0,
    retry_after_ms: i64  = 0,
}

inline fn matrix_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_matrix_room_id"; }
    if rc == 2 { return "non_monotonic_sync_batch"; }
    if rc == 3 { return "m_limit_exceeded_429"; }
    return "unknown_matrix_error";
}

inline fn sync_room(
    room_id:        const u8[:],
    since_batch:    i64,
    next_batch:     i64,
    events_in_page: i64,
    http_status:    i64,
    retry_after_ms: i64,
) -> MatrixSyncResult {
    if !integration_matrix_core::valid_room_id(room_id) || since_batch < 0 || events_in_page < 0 {
        return MatrixSyncResult { ok: false, rc: 1, .. };
    }
    if http_status == 429 {
        let w = if retry_after_ms > 0 { retry_after_ms } else { 1000 };
        return MatrixSyncResult { ok: false, rc: 3, retry_after_ms: w, .. };
    }
    if events_in_page > 0 && next_batch <= since_batch {
        return MatrixSyncResult { ok: false, rc: 2, .. };
    }
    if events_in_page == 0 && next_batch < since_batch {
        return MatrixSyncResult { ok: false, rc: 2, .. };
    }
    return MatrixSyncResult { ok: true, rc: 0, new_events: events_in_page, next_batch: next_batch, retry_after_ms: 0 };
}
