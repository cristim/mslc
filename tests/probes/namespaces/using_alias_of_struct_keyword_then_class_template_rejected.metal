// EXPECT: error redefinition of "Fwd" as different kind of symbol
//
// The alias declared the struct tag Fwd, so a class template cannot take the name. Apple: "redefinition of 'Fwd'
// as different kind of symbol".
#include <metal_stdlib>
using namespace metal;
using B = struct Fwd;
template <typename T> struct Fwd { T a; };
kernel void using_alias_of_struct_keyword_then_class_template_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
