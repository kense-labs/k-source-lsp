namespace source_lsp_core;

import std;

// req: 1=initialize, 2=didOpen, 3=hover, 4=shutdown, 5=exit
inline fn valid_req(req: i64) -> bool {
    return req >= 1 && req <= 5;
}
