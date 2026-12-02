// EXPECT: valid
// faceforward(n, i, nref) is n when dot(nref, i) < 0, else -n: GLSL.std.450 FaceForward, same
// argument order. It takes vectors only (Apple reports faceforward of three scalars as
// ambiguous), and a scalar beside a vector is broadcast.
// DISASM-MATCH: OpExtInst %v3float %[0-9]+ FaceForward %
// DISASM-MATCH: OpExtInst %v4half %[0-9]+ FaceForward %
#include <metal_stdlib>
using namespace metal;
kernel void math_faceforward(
    device const float3* v [[buffer(0)]],
    device const half4* h [[buffer(1)]],
    device const float* f [[buffer(2)]],
    device float3* vout [[buffer(3)]],
    device half4* hout [[buffer(4)]],
    device float3* wout [[buffer(5)]],
    uint i [[thread_position_in_grid]])
{
    vout[i] = faceforward(v[i], v[i + 1u], v[i + 2u]);
    hout[i] = faceforward(h[i], h[i + 1u], h[i + 2u]);
    wout[i] = faceforward(v[i], v[i + 1u], f[i]);
}
