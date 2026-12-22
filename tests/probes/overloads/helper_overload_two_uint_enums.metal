// EXPECT: valid
// DISASM: %int_11
// DISASM: %int_22
// DISASM-NOT: %int_99
// Each enumeration picks its own overload; another enumeration is never a match.
#include <metal_stdlib>
using namespace metal;
enum class A : uint { x };
enum class B : uint { x };
int f(A a) { return 11; }
int f(B b) { return 22; }
int f(uint u) { return 99; }
kernel void k(device int* out [[buffer(0)]]) { out[0] = f(B::x) + f(A::x); }
