// EXPECT: valid
// [temp.res]: without typename T::b is not a type, so the first g drops out and the second is called.
// DISASM: OpConstant %uint 2
#include <metal_stdlib>
using namespace metal;
struct S { typedef uint b; };
template <typename T> enable_if_t<(sizeof(T::b) > 0), uint> g(uint a) { return 1u; }
template <typename T> uint g(float a) { return 2u; }
kernel void static_member_type_without_typename_removes_candidate(device uint *o [[buffer(0)]]) { o[0] = g<S>(1u); }
