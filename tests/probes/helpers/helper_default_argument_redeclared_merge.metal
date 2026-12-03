// EXPECT: valid
// Refs #465: one module, two stages. A later declaration adds a default to a prototype's parameter, and to an
// earlier parameter than the first declaration defaulted; the call takes both.
#include <metal_stdlib>
using namespace metal;
float u(float a, float b, float c = 1.0f);
float u(float a, float b = 2.0f, float c);
float u(float a, float b, float c) { return a + b * 10.0f + c * 100.0f; }
float h(float a) { return u(a); }
vertex float4 vs(uint v [[vertex_id]]) { return float4(h(float(v)), 0, 0, 1); }
fragment float4 fs() { return float4(h(2.0f) + u(1.0f), 0, 0, 1); }
