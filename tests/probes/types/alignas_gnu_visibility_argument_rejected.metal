// EXPECT: error 'visibility' attribute takes one argument
//
// Apple: "'visibility' attribute takes one argument".
struct __attribute__((visibility)) S { float a; };
kernel void alignas_gnu_visibility_argument_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    S s = { 1 };
    out[i] = s.a;
}
