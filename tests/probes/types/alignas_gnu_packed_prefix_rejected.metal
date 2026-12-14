// EXPECT: error cannot express
//
// packed after "struct" is refused: members at offsets 1 and 5 cannot be a SPIR-V buffer layout. Apple accepts it
// (alignof 1, sizeof 5 for this struct); mslc is deliberately stricter.
struct __attribute__((packed)) S { char c; float a; };
kernel void alignas_gnu_packed_prefix_rejected(device float *out [[buffer(0)]], device S *s [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = s[0].a;
}
