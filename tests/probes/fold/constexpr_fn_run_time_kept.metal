// Calls where the language needs no constant run as written: a const local, a conditional with an arm the
// evaluator does not type, a template beside a plain function, and a constexpr local it cannot evaluate.
// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %int
// DISASM-MATCH: OpFunctionCall %float
#include <metal_stdlib>
using namespace metal;

constexpr int sq(int x) { return x * x; }
template <typename T> constexpr int pick(T x) { return 2; }
constexpr int pick(int x) { return 1; }
namespace N { enum E { A }; constexpr int h(E) { return 5; } }
constexpr int h(int) { return 6; }
constexpr float g(float x) { return x; }
kernel void k(device int* o [[buffer(0)]], device float2* v [[buffer(1)]]) {
	const int y = int(4 * ((sq(1) == 1 ? 1 : v[0].x) / 2));
	const int p = pick(1.5f);
	const int q = h(N::A);
	constexpr float w = (g(1.0f) == 1.0f ? 1 : sqrt(2.0f)) / 2;
	o[0] = y + p + q + int(w * 8.0f);
}
