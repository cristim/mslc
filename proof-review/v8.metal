// EXPECT valid
// Constant lanes keep their order: ushorts 16256, 16384, 16448, 16512 in turn; -0 is 32768.
#include <metal_stdlib>
using namespace metal;
constant bfloat4 c = { 1.0bf, 2.0bf, 3.0bf, 4.0bf };
constant bfloat2 z = bfloat2(-0.0f, 1.0f);
constant bfloat3 e = bfloat3(0.0bf);
kernel void k(device bfloat4* o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
    o[0] = c;
    o[1] = c.wzyx;
    o[2].xy = z;
    o[3].x = c[g & 3];
    o[4].xyz = e;
}
