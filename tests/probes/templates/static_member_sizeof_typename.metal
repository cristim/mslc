// EXPECT: valid
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %uint_8[_0-9]* Aligned 4
// sizeof and alignof of a member type named through T with typename: 8 for a uint2.
#include <metal_stdlib>
using namespace metal;
struct S { typedef uint2 b; };
template <typename T> uint size() { return uint(sizeof(typename T::b)); }
kernel void static_member_sizeof_typename(device uint *o [[buffer(0)]]) { o[0] = size<S>(); }
