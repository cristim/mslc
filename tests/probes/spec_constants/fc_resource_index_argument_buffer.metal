// EXPECT: valid
// MSL 5.8.1.4, issue #528: an argument buffer at a function constant index.
// REFLECT: "kind": "ArgumentBuffer", "metal_index_constant": { "spec_id": 65536, "offset": 0 }
// REFLECT-NOT: "metal_index":
#include <metal_stdlib>
using namespace metal;
struct Args { texture2d<float> t; device float4 *out; };
constant int c [[function_constant(0)]];
kernel void k(constant Args &args [[buffer(c)]]) { args.out[0] = args.t.read(uint2(0)); }
