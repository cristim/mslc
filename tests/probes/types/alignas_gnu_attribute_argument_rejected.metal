// EXPECT: error 'unused' attribute takes no arguments
//
// Apple: "'unused' attribute takes no arguments". A dropped attribute still takes only the arguments Apple takes:
// none for unused, used, noreturn and const, strings for deprecated, one string for visibility.
struct S { float a __attribute__((unused(1))); };
kernel void alignas_gnu_attribute_argument_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    S s = { 1 };
    out[i] = s.a;
}
