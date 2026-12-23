// EXPECT: valid
// MSL 5.8.1.4, issue #528: an integer texture at a function constant index is written; it has no sRGB flag.
// REFLECT: "kind": "Texture", "metal_index_constant": { "spec_id": 65536, "offset": 0 }
// REFLECT-NOT: texture_flags
// DISASM: OpImageWrite
#include <metal_stdlib>
using namespace metal;
constant int t [[function_constant(0)]];
kernel void k(texture2d<uint, access::write> tex [[texture(t)]]) { tex.write(uint4(1), uint2(0)); }
