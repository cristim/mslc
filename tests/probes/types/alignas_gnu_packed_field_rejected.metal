// EXPECT: error cannot express
//
// packed on one field is refused the same way. Apple accepts it (alignof 1 for the field); mslc is deliberately stricter.
struct S { char c; float a __attribute__((packed)); };
kernel void alignas_gnu_packed_field_rejected(device float *out [[buffer(0)]], device S *s [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = s[0].a;
}
