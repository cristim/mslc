// EXPECT: error that "Box<int>" names is declared and not defined
//
// A specialization that is declared and not yet defined is an incomplete type, not the template's own body.
// Apple: "variable has incomplete type 'Box<int>'".
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { T v; };
template <> struct Box<int>;
kernel void template_class_specialization_declared_not_defined_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    Box<int> b;
    out[i] = 1.0f;
}
template <> struct Box<int> { int v; };
