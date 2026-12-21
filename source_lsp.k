namespace source_lsp;

import std;
import .internal.source_lsp_core;

// phase: 0=uninit, 1=ready, 2=shutting_down, 3=exited
struct LspServer {
    phase:     i64 = 0,
    open_docs: i64 = 0,
}

struct LspReply {
    ok:          bool = false,
    rc:          i64  = 0,
    jsonrpc_err: i64  = 0,
    phase_after: i64  = 0,
}

inline fn lsp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown_lsp_method"; }
    if rc == 2 { return "server_not_initialized"; }
    if rc == 3 { return "invalid_request_for_phase"; }
    return "unknown_error";
}

inline fn handle_request(st: LspServer&, req: i64) -> LspReply {
    if !source_lsp_core::valid_req(req) {
        return LspReply { ok: false, rc: 1, jsonrpc_err: -32601, phase_after: st.phase };
    }
    if st.phase == 0 && req != 1 {
        return LspReply { ok: false, rc: 2, jsonrpc_err: -32002, phase_after: st.phase };
    }
    if st.phase == 0 && req == 1 {
        st.phase = 1;
        return LspReply { ok: true, rc: 0, jsonrpc_err: 0, phase_after: 1 };
    }
    if st.phase == 1 {
        if req == 1 || req == 5 {
            return LspReply { ok: false, rc: 3, jsonrpc_err: -32600, phase_after: 1 };
        }
        if req == 2 { st.open_docs += 1; }
        if req == 4 { st.phase = 2; }
        return LspReply { ok: true, rc: 0, jsonrpc_err: 0, phase_after: st.phase };
    }
    if st.phase == 2 && req == 5 {
        st.phase = 3;
        return LspReply { ok: true, rc: 0, jsonrpc_err: 0, phase_after: 3 };
    }
    return LspReply { ok: false, rc: 3, jsonrpc_err: -32600, phase_after: st.phase };
}
