// EXPECT: error different alignment requirement
//
// A class template declared with alignas(8) and defined with alignas(16): both are constants, so they are compared.
// Apple: "redeclaration has different alignment requirement (16 vs 8)".
template <typename X> struct alignas(8) P;
template <typename X> struct alignas(16) P { X a; };
kernel void alignas_forward_decl_template_mismatch_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
