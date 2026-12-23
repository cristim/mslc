// EXPECT: valid
// Refs #565. The alias is used by a default template argument.
// DISASM: OpConstant %uint 2
#include <metal_stdlib>
using namespace metal;
struct Q { typedef uint b; };
template <typename X> using E = enable_if_t<(sizeof(X::b) > 0), uint>;
template <typename T, typename = E<T> > uint g(uint a) { return 1u; }
template <typename T> uint g(float a) { return 2u; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = g<Q>(1u); }
