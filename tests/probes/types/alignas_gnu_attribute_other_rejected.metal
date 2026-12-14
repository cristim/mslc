// EXPECT: error not lowered
//
// An attribute other than aligned and packed on a struct is refused rather than dropped. Apple accepts unused
// (with a warning); mslc is deliberately stricter.
struct __attribute__((unused)) S { float a; };
kernel void alignas_gnu_attribute_other_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0;
}
