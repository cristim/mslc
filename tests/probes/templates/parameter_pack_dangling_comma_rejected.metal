// EXPECT: error an argument is missing beside the comma of a pack expansion
#include <metal_stdlib>
using namespace metal;
uint g() { return 3u; }
template <typename... Ts> uint f(Ts... xs) { return g(xs...,); }
kernel void parameter_pack_dangling_comma_rejected(device uint *o [[buffer(0)]]) { o[0] = f(); }
