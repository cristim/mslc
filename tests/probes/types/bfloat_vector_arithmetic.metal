// EXPECT: valid
// MSL 2.24, 3.1: operators on bfloat vectors are computed lane by lane in float and rounded back; comparisons give
// a boolN; a scalar beside a vector is a bfloat first; a bfloat scalar beside a float vector gives float.
// DISASM-MATCH: OpFAdd %v3float
// DISASM-MATCH: OpFMul %v3float
// DISASM-MATCH: OpFOrdLessThan %v3bool
// DISASM-MATCH: OpBitwiseXor %ushort %[0-9]+ %ushort_32768
// DISASM-MATCH: OpIAdd %uint %[0-9]+ %uint_32767
// DISASM-MATCH: OpConvertUToF %float
#include <metal_stdlib>
using namespace metal;
kernel void k(device float4* o [[buffer(0)]], device const float4* f [[buffer(1)]], device const int* n [[buffer(2)]],
    uint g [[thread_position_in_grid]]) {
    bfloat3 a = bfloat3(f[g].xyz);
    bfloat3 b = bfloat3(f[g + 1].xyz);
    bfloat s = 2.5bf;
    bfloat3 c = a + b * s - a / n[g];
    c += b; c -= n[g]; c *= s; c /= a; ++c; c--;
    c.xy += b.zx;
    c.z *= 3;
    bfloat3 d = -c + +a;
    bool3 less = a < b;
    bool3 same = d == s;
    float3 wide = float3(a) + f[g].xyz;
    float3 more = s * f[g].xyz;
    float3 sum = f[g].xyz;
    sum += float3(a);
    float3 splatted = s;
    bfloat3 e = g > 2 ? a : s;
    o[g] = float4(wide + more + sum + float3(c) + float3(e) + splatted, float(all(less)) + float(any(same)) + float3(d).x);
}
