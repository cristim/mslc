// EXPECT: valid
// Refs #555 (C++17 [temp.deduct]p8). A name S really lacks, among others it has, takes the candidate out.
// DISASM: OpConstant %int 152
#include <metal_stdlib>
using namespace metal;
struct S { uint2 b; enum Mode { x = 1 }; };
template <typename T> enable_if_t<(sizeof(T::nope) > 4), int> pick(int a) { return 151; }
template <typename T> int pick(float a) { return int(a) + 152; }
kernel void m(device int* o [[buffer(0)]]) { o[0] = pick<S>(o[1]); }
