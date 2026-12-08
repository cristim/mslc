// EXPECT: error ldexp's vector exponent has to be an int vector
// Apple: no matching function for call to 'ldexp' for ldexp(float3, uint3); only intN beside a
// vector, or any scalar.
#include <metal_stdlib>
using namespace metal;
kernel void math_ldexp_uint_vector_exponent(device float3* a [[buffer(0)]], device uint3* e [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    a[i] = ldexp(a[i], e[i]);
}
