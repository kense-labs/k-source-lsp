import std;
import source_lsp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ph in 0..4 {
        for req in 1..7 {
            var srv = source_lsp::LspServer { phase: ph, open_docs: 0 };
            let exp = (ph == 0 && req == 1) || (ph == 1 && (req == 2 || req == 3 || req == 4)) || (ph == 2 && req == 5);
            let want_ph = if !exp { ph } else if req == 1 { 1 } else if req == 4 { 2 } else if req == 5 { 3 } else { ph };
            let r = source_lsp::handle_request(srv, req);
            let post = if exp {
                r.rc == 0 && r.jsonrpc_err == 0 && r.phase_after == want_ph && srv.phase == want_ph
            } else {
                r.rc > 0 && r.jsonrpc_err < 0 && srv.phase == ph
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
