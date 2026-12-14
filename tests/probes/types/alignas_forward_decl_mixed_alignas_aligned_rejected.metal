// EXPECT: error different alignment requirement
//
// An aligned attribute on a later forward declaration raises what the declarations ask for, so alignas(8) on the
// definition no longer matches. Apple: "redeclaration has different alignment requirement (8 vs 16)".
struct alignas(8) F;
struct __attribute__((aligned(16))) F;
struct alignas(8) F { float a; };
kernel void alignas_forward_decl_mixed_alignas_aligned_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
