// EXPECT: error a write to a float or half colour texture whose [[texture]] index is a function constant
// MSL 5.8.1.4. The sRGB flag word is found by Metal index.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
kernel void k(texture2d<half, access::write> t [[texture(c)]]) { t.write(half4(1), uint2(0)); }
