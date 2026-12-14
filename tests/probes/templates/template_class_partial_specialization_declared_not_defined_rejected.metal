// EXPECT: error that "Pair<int,4>" names is declared and not defined
//
// A declared partial specialization is chosen for the arguments it matches, and is incomplete, even beside a
// defined explicit one for other arguments. Apple: "implicit instantiation of undefined template 'Pair<int, 4>'".
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct Pair { T v; };
template <typename T> struct Pair<T, 4>;
template <> struct Pair<float, 4> { float v; };
kernel void template_class_partial_specialization_declared_not_defined_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    Pair<float, 4> ok;
    ok.v = 1.0f;
    Pair<int, 4> p;
    out[i] = ok.v;
}
