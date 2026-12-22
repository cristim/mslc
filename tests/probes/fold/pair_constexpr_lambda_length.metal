// EXPECT: valid
// A lambda whose body has an array sized by a constexpr call (#533, #538).
// DISASM-MATCH: OpTypeArray %uint %uint_9
#include <metal_stdlib>
using namespace metal;
constexpr int sq(int x) { return x * x; }
kernel void k(device uint* o [[buffer(0)]]) {
	auto f = [] { uint a[sq(3)] = { 1u }; return uint(sizeof(a)); };
	o[0] = f();
}
