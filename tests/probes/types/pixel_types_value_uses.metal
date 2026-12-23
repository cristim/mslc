// MSL 2.7, chapter 8: a pixel data type converts to its ALU type in a swizzle store, an element list, a
// matrix column and a call that chooses among overloads; a typedef or a template parameter of one
// constructs it.
#include <metal_stdlib>
using namespace metal;
typedef rgba8unorm<half4> Colour;
typedef r8unorm<half> Gray;
struct Held { half b; };
float which(half4) { return 1.0; }
float which(float4) { return 7771.0; }
float alone(half) { return 2.0; }
float alone(float) { return 7772.0; }
template <typename T> T made(half4 v) { T t = T(v); return t; }
template <typename T> T none() { return T(); }
kernel void pixel_types_value_uses(device Colour *p [[buffer(0)]], device Gray *q [[buffer(1)]],
    device rg8unorm<half2> *two [[buffer(2)]], device float4 *o [[buffer(3)]], uint i [[thread_position_in_grid]]) {
    half4 v = half4(0.0h);
    v.wzyx = p[i];
    v.xy = two[i];
    v.z = q[i];
    half one = {q[i]};
    half list[2] = {q[i], q[i + 1]};
    half2 pair = {q[i], q[i + 1]};
    Held held = {q[i]};
    half4x4 built = half4x4(p[i], p[i + 1], p[i + 2], p[i + 3]);
    half4x4 braced = {p[i], p[i + 1], p[i + 2], p[i + 3]};
    o[i] = float4(v + built * braced[0]) + float4(one + list[1] + pair.y + held.b);
    o[i + 1] = float4(which(p[i]), alone(q[i]), 0, 0);
    p[i] = Colour(v);
    p[i + 1] = made<Colour>(v);
    p[i + 2] = Colour();
    p[i + 3] = none<Colour>();
    q[i] = Gray(one);
}
// EXPECT: valid
// DISASM: OpMatrixTimesVector
// DISASM-NOT: 7771
// DISASM-NOT: 7772
