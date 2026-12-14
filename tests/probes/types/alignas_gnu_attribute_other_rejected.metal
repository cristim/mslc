// EXPECT: error the attribute "may_alias" is not lowered
//
// Apple knows may_alias (__has_attribute is 1) and accepts it here. mslc drops only the names Apple itself does not
// know, so one that may carry meaning is refused, not dropped. The __x__ spelling is the same name.
struct __attribute__((__may_alias__)) S { float a; };
kernel void alignas_gnu_attribute_other_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    S s = { 1 };
    out[i] = s.a;
}
