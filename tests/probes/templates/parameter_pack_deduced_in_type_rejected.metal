// EXPECT: error names its parameter pack
#include <metal_stdlib>
using namespace metal;
template <typename A = uint, typename B = uint> struct Two { A a; B b; };
template <typename... Ts> uint f(Two<Ts...> t) { return sizeof...(Ts); }
kernel void parameter_pack_deduced_in_type_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { Two<uint, uint> t; t.a = i; t.b = i; o[0] = f(t); }
