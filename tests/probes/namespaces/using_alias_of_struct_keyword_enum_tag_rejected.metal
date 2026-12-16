// EXPECT: error an elaborated struct type must name a struct declared earlier in the unit ("E")
//
// A name declared as an enum is not made a forward-declared struct. Apple: "use of 'E' with tag type that does
// not match previous declaration".
#include <metal_stdlib>
using namespace metal;
enum E { First };
using B = struct E;
kernel void using_alias_of_struct_keyword_enum_tag_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
