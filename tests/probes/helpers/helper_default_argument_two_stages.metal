// EXPECT: valid
// DISASM-NOT: %int_1000
// Refs #460: one module, two stages. The call f(a) chooses f(int, float) once and for all; emitting the shared helper
// h for the second stage must not re-resolve it against a list the first emission completed (f(int, int) has 1000).
#include <metal_stdlib>
using namespace metal;
int f(int a, float b = 1) { return a * 100 + int(b * 10.0f); }
int f(int a, int b) { return a * 1000 + b; }
int h(int a) { return f(a); }
vertex float4 vs(uint v [[vertex_id]]) { return float4(float(h(int(v))), 0, 0, 1); }
fragment float4 fs() { return float4(float(h(2)), 0, 0, 1); }
