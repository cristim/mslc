// EXPECT: valid
//
// aligned() with empty parentheses is the default, 16. Apple accepts it; also __aligned__ and a constant expression.
struct __attribute__((aligned())) S { float a; };
struct __attribute__((__aligned__(2 * 8))) T { float a; };
static_assert(alignof(S) == 16 && alignof(T) == 16, "16");
kernel void alignas_gnu_aligned_empty_parentheses(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
