// EXPECT: valid
//
// INT_MIN as a template argument takes part in the constant expressions of the instance. Apple: sizeof 3 for
// both spellings, 5 for another argument.
template <int N> struct T { char c[N < 0 ? 3 : 5]; char d[(N >> 31) + 2]; };
static_assert(sizeof(T<(1 << 31)>) == 4 && sizeof(T<-2147483647 - 1>) == 4 && sizeof(T<7>) == 7, "");
kernel void template_class_argument_smallest_int(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
