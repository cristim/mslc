// EXPECT: valid
// DISASM: %int_5
// DISASM-NOT: %int_99
// A template declared below the call takes no part in it.
#include <metal_stdlib>
using namespace metal;
enum E { ea = 3, eb };
int f(E e) { return 11; }
int g(int x) { return 5; }
int g(float x) { return 99; }
kernel void k(device int* o [[buffer(0)]]) { o[0] = g(f(eb)); }
template <typename T> T f(T x) { return x; }
