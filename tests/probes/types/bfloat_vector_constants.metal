// EXPECT: valid
// MSL 4.2: a program-scope bfloatN constant folds, from a constructor, a splat, a braced list and a cast float piece that
// rounds to nearest even (1 + 2^-8 + 2^-20 is 0x3f81).
// DISASM-MATCH: OpConstant %ushort 16257
// DISASM-MATCH: OpConstantComposite %_arr_
#include <metal_stdlib>
using namespace metal;
constant bfloat4 a = bfloat4(bfloat(1.0f), bfloat(2.0f), bfloat(1.00390720367431640625f), bfloat(4.0f));
constant bfloat3 b = bfloat3(2.0bf);
constant bfloat2 c = { 1.0bf, 3.0bf };
kernel void k(device bfloat4* o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
    o[g] = a + bfloat4(b, c.y);
    o[g + 1].xy = c;
}
