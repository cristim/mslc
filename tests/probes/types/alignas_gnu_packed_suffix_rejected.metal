// EXPECT: error cannot express
//
// packed after the closing brace is refused the same way. Apple accepts it; mslc is deliberately stricter.
struct S { char c; float a; } __attribute__((packed));
kernel void alignas_gnu_packed_suffix_rejected(device float *out [[buffer(0)]], device S *s [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = s[0].a;
}
