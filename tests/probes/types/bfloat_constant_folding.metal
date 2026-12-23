// EXPECT: valid
// MSL 2.24: constants of type bfloat fold, each step rounded to bfloat: as_type keeps the bits, a product of two
// bfloats is a bfloat (70000 is 70144 as one), and an integer beside a bfloat converts to it first (257 is 256).
// DISASM-MATCH: OpConstant %ushort 16256[^0-9]
// DISASM-MATCH: OpConstant %float 140288[^0-9]
// DISASM-MATCH: OpConstant %float 768[^0-9]
// DISASM-MATCH: OpConstantComposite %_struct_[0-9]+ %ushort_16320
#include <metal_stdlib>
using namespace metal;
constant ushort one = as_type<ushort>(bfloat(1.0f));
constant float product = bfloat(70000.0f) * bfloat(2.0f);
constant float rounded = bfloat(3.0f) * 257;
constant bfloat k = 1.5bf;
kernel void f(device ushort* o [[buffer(0)]], device float* v [[buffer(1)]], device bfloat* b [[buffer(2)]]) {
    o[0] = one;
    v[0] = product;
    v[1] = rounded;
    b[0] = k;
}
