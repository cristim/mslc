// EXPECT: valid
// Refs #555 (C++17 [temp.deduct]; values from clang++ -std=c++17). A name T lacks, in a signature, takes the template
// out of the candidates: pick<Without> is the float overload.
// DISASM: OpConstant %int 151
// DISASM: OpConstant %int 152
#include <metal_stdlib>
using namespace metal;
template <typename T> enable_if_t<(T::n > 0), int> pick(int a) { return a + 151; }
template <typename T> int pick(float a) { return int(a) + 152; }
struct With { enum { n = 1 }; };
struct Without { int x; };
kernel void m(device int* o [[buffer(0)]]) { o[0] = pick<With>(o[1]) + pick<Without>(o[2]); }
