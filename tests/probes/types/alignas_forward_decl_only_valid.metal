// EXPECT: valid
//
// A forward declaration with alignas that is never defined or used. Apple accepts it.
struct alignas(16) Fwd;
kernel void alignas_forward_decl_only_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
