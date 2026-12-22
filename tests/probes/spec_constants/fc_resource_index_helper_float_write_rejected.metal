// EXPECT: error is handed to "outer", which calls is_null_texture on it or writes it as float or half
// Issues #528 and #514: the write is two helpers down, and still no index may be made up for it.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
void inner(texture2d<half, access::write> t) { t.write(half4(1), uint2(0)); }
void outer(texture2d<half, access::write> t) { inner(t); }
kernel void k(texture2d<half, access::write> t [[texture(c)]]) { outer(t); }
