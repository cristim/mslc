// EXPECT: valid
// ldexp(floatN, intN) and ldexp(floatN, any scalar integer) are Apple's overloads.
// DISASM: Ldexp
#include <metal_stdlib>
using namespace metal;
kernel void math_ldexp_int_vector_exponent(device float3* a [[buffer(0)]], device int3* e [[buffer(1)]],
    device uint* s [[buffer(2)]], uint i [[thread_position_in_grid]])
{
    a[i] = ldexp(a[i], e[i]) + ldexp(a[i], s[i]);
}
