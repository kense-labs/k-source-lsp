import std;
import source_lsp from "..";

fn main() {
    var srv = source_lsp::LspServer { .. };
    let e = source_lsp::handle_request(srv, 3); // hover before init
    assert(!e.ok && e.rc == 2 && e.jsonrpc_err == -32002);
    assert(source_lsp::lsp_diagnostic(e.rc) == "server_not_initialized");

    assert(source_lsp::handle_request(srv, 1).ok);
    assert(source_lsp::handle_request(srv, 2).ok && srv.open_docs == 1);
    assert(source_lsp::handle_request(srv, 4).ok && srv.phase == 2);
    assert(source_lsp::handle_request(srv, 5).ok && srv.phase == 3);
    assert(source_lsp::lsp_diagnostic(3) == "invalid_request_for_phase");
    assert(source_lsp::lsp_diagnostic(99) == "unknown_error");
    let e1 = source_lsp::handle_request(srv, 99);
    assert(!e1.ok && e1.rc == 1);
    let e3b = source_lsp::handle_request(srv, 2);
    assert(!e3b.ok && e3b.rc == 3);
    var srv2 = source_lsp::LspServer { .. };
    assert(source_lsp::handle_request(srv2, 1).ok);
    let e3a = source_lsp::handle_request(srv2, 1);
    assert(!e3a.ok && e3a.rc == 3);
    print("E2E OK");
}
