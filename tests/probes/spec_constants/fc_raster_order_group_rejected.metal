// EXPECT: error [[raster_order_group]] with an index from a function constant is not lowered: a Location is a literal
// MSL 5.8.1.5. Refused with the same reason.
#include <metal_stdlib>
using namespace metal;
constant int g [[function_constant(0)]];
fragment float4 f(texture2d<float> t [[texture(0), raster_order_group(g)]]) { return t.read(uint2(0)); }
