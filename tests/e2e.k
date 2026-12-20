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
    print("E2E OK");
}
