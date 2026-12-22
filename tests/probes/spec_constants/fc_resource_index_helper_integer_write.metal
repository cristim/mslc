// EXPECT: valid
// An integer write and a read need no flag, so a helper takes the texture as any other.
// DISASM-MATCH: OpImageWrite
// REFLECT: "kind": "Texture", "metal_index_constant": { "spec_id": 65536, "offset": 0 }
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
constant int d = c + 1;
void put(texture2d<uint, access::write> t, texture2d<float> s) { t.write(uint4(s.read(uint2(0))), uint2(0)); }
kernel void k(texture2d<uint, access::write> t [[texture(c)]], texture2d<float> s [[texture(d)]]) { put(t, s); }
