// EXPECT: valid
// An operator function that names a file-scope sampler is emitted per entry point, so a kernel that only writes
// p * t (no named call to it) still gets its own copy: the scan before emission treats the operator as a callee.
#include <metal_stdlib>
using namespace metal;
constexpr sampler S(filter::linear);
struct P { float x; };
float4 operator*(P p, texture2d<float> t) { return t.sample(S, float2(p.x)); }
fragment float4 a(texture2d<float> t [[texture(0)]]) { P p; p.x = 0.25; return p * t; }
fragment float4 b(texture2d<float> t [[texture(0)]]) { P p; p.x = 0.75; return p * t; }
