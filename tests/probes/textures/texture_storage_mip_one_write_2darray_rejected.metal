// EXPECT: error the mip argument of write on an access::write texture has to be the literal 0
#include <metal_stdlib>
using namespace metal;
kernel void hit(texture2d_array<float, access::write> a [[texture(0)]], uint3 t [[thread_position_in_grid]]) { a.write(float4(1), t.xy, t.z, 1u); }
