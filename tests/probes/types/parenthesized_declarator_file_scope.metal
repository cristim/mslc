// EXPECT: valid
// A file-scope constant and sampler whose declarator is in parentheses, "constant float(g) = 1;": alone, in a list,
// nested, with an array length, of a struct type and under alignas. Apple accepts each; the values are Apple's.
#include <metal_stdlib>
using namespace metal;
struct S { float a; };
constant float(g) = 1, (h) = 2;
constant float((n)) = 3;
constant float(arr)[2] = { 4, 5 };
constant S(s) = { 6 };
alignas(16) constant float(al) = 7;
constexpr sampler(smp);
static_assert(sizeof(g) == 4 && sizeof(h) == 4 && sizeof(n) == 4 && sizeof(arr) == 8 && sizeof(s) == 4, "sizes");
static_assert(alignof(al) == 16, "under alignas");
kernel void parenthesized_declarator_file_scope(device float *out [[buffer(0)]], texture2d<float> t [[texture(0)]],
    uint i [[thread_position_in_grid]])
{
    out[i] = g + h + n + arr[1] + s.a + al + t.sample(smp, float2(0)).x;
}
