// EXPECT: error a parameter pack of a member template is not lowered
#include <metal_stdlib>
using namespace metal;
struct S { uint a; template <typename... Ts> uint f(Ts... xs) const { return a; } };
kernel void parameter_pack_member_template_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = i; }
