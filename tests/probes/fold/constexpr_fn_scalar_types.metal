// Widths, signedness and wrapping in a constexpr body are those of constant folding: uint wraps, a char is
// truncated on store, a long keeps 64 bits, float and half are evaluated, && does not evaluate its right side.
// EXPECT: valid
// DISASM-MATCH: OpConstant %uint 4294967290[^0-9]
// DISASM-MATCH: OpConstant %int -56[^0-9]
// DISASM-MATCH: OpConstant %int 1025[^0-9]
// DISASM-MATCH: OpConstant %float 3.75[^0-9]
// DISASM-MATCH: OpConstant %half 0x1.8p\+1
// DISASM-MATCH: OpConstant %int 4444[^0-9]
// DISASM-MATCH: OpConstant %int 77[^0-9]
#include <metal_stdlib>
using namespace metal;

constexpr uint under(uint v) { return v - 10u; }
constexpr long high(int n) { return 1L << n; }
static_assert(high(40) == 1099511627776L && high(63) < 0L, "a long shifts by up to 63");
constexpr int narrow(int v) { char c = v; return c; }
constexpr int wide(int v) { long big = v; big *= big; return int(big >> 30) + 1; }
constexpr float mix3(float a, float b) { return a * 0.5f + b / 4.0f; }
constexpr half twice(half h) { half r = h; r += h; return r; }
enum Mode { Off = 3, On = 44 };
constexpr Mode flip(Mode m) { return m == Off ? On : Off; }
constexpr bool safe(int d) { return d != 0 && 10 / d > 1; }
constexpr int guard() { return safe(0) || safe(20) ? 0 : 77; }
constant uint A = under(4u);
constant int B = narrow(200);
constant int C = wide(1 << 20);
constant float E = mix3(4.0f, 7.0f);
constant half F = twice(1.5h);
constant int G = flip(Off) * 101;
constant int I = guard();
static_assert(mix3(4.0f, 7.0f) == 3.75f, "float");
static_assert(under(4u) > 100u, "unsigned");
kernel void k(device float* o [[buffer(0)]]) { o[0] = float(A) + B + C + E + float(F) + G + I; }
