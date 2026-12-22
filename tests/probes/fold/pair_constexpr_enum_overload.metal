// EXPECT: valid
// A constant evaluation picks the enum overload over the integer one (#533, #542).
// DISASM-MATCH: OpReturnValue %int_7
// DISASM-MATCH: OpReturnValue %int_9
#include <metal_stdlib>
using namespace metal;
enum E { a = 1 };
constexpr int g(E) { return 7; }
constexpr int g(int) { return 9; }
constexpr int f() { E e = a; return g(e) * 10 + g(a + 1); }
kernel void k(device int* o [[buffer(0)]]) { static_assert(f() == 79, "value"); o[0] = f(); }
