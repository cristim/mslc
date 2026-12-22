// EXPECT: valid
// MSL 2.24: floor, sqrt, sign and exp of a scalar bfloat are the float functions, as Apple's compiler has them.
// DISASM-MATCH: OpExtInst %float %[0-9]+ Floor
// DISASM-MATCH: OpExtInst %float %[0-9]+ Sqrt
// DISASM-MATCH: OpExtInst %float %[0-9]+ Exp
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], device const bfloat* a [[buffer(1)]]) {
    static_assert(sizeof(sqrt(a[0])) == 4, "float");
    o[0] = floor(a[0]) + sqrt(a[1]) + sign(a[2]) + exp(a[3]);
}
