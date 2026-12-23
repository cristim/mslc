// Overloads, default arguments, a function template with explicit arguments, a static constexpr member function,
// a namespace, a program-scope constant read from a body and a call inside a template instance.
// EXPECT: valid
// DISASM-MATCH: OpConstant %int 1002[^0-9]
// DISASM-MATCH: OpConstant %int 2001[^0-9]
// DISASM-MATCH: OpConstant %int 530[^0-9]
// DISASM-MATCH: OpConstant %int 864[^0-9]
// DISASM-MATCH: OpConstant %int 4321[^0-9]
// DISASM-MATCH: OpTypeArray %int %uint_11(_[0-9]+)?[^0-9]
#include <metal_stdlib>
using namespace metal;

constexpr int kind(int v) { return 1000 + v; }
constexpr int kind(uint v) { return 2000 + int(v); }
constexpr int add(int a, int b = 500) { return a + b; }
template <int N> constexpr int scaled(int v) { return v * N; }
template <typename T> constexpr T twiceOf(T v) { return v + v; }
struct S { static constexpr int cube(int x) { return x * x * x; } };
constant int Base = 4000;
namespace n { constexpr int off(int v) { return Base + v; } }
constant int A = kind(2);
constant int B = kind(1u);
constant int C = add(30);
constant int E = scaled<8>(twiceOf<int>(54));
constant int F = n::off(321);
static_assert(S::cube(3) == 27, "member");
template <int N> int local() { int t[add(N, 0)] = { 0 }; static_assert(add(N, 0) == 11, "n"); return t[N - 1]; }
kernel void k(device int* o [[buffer(0)]]) { o[0] = A + B + C + E + F + local<11>(); }
