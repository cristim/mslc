// EXPECT: error not lowered
//
// An attribute that is not dropped or lowered is refused. Apple accepts an unknown attribute with a warning;
// mslc is deliberately stricter.
struct __attribute__((no_such_attribute)) S { float a; };
kernel void alignas_gnu_attribute_other_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
