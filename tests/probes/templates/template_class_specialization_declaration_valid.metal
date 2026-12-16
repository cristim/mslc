// EXPECT: valid
//
// "template <> struct Box<int>;" declares a specialization, which is defined later, or never when nothing names
// it. A declaration repeated, or after the definition, adds nothing. Apple accepts each, with these sizes.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { T v; };
template <> struct Box<int>;
template <> struct Box<float>;
template <> struct Box<float>;
template <> struct Box<float> { float v; float w; };
template <> struct Box<float>;
template <typename T, int N> struct Pair { T v; };
template <typename U> struct Pair<U, 4>;
template <typename T> struct Pair<T, 4> { T v; T w; };
template <typename T> struct Pair<T, 2>;
template <> struct Pair<float, 2> { float v[3]; };
static_assert(sizeof(Box<float>) == 8 && sizeof(Box<uint>) == 4, "the specialization, and the template");
static_assert(sizeof(Pair<int, 4>) == 8 && sizeof(Pair<float, 2>) == 12 && sizeof(Pair<int, 3>) == 4, "");
kernel void template_class_specialization_declaration_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    Box<float> b;
    b.w = 1.0f;
    Pair<float, 4> p;
    p.w = 2.0f;
    out[i] = b.w + p.w;
}
