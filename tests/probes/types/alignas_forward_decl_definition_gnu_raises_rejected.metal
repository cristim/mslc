// EXPECT: error different alignment requirement
//
// The definition's own aligned counts toward its alignment requirement. Apple: "(16 vs 8)".
struct alignas(8) F;
struct alignas(8) __attribute__((aligned(16))) F { float a; };
kernel void alignas_forward_decl_definition_gnu_raises_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
