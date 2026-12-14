// EXPECT: error is declared after an instance of it was made
//
// Apple: "explicit specialization of 'Box<int>' after instantiation".
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { T v; };
static_assert(sizeof(Box<int>) == 4, "");
template <> struct Box<int>;
kernel void template_class_specialization_declaration_after_instance_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
