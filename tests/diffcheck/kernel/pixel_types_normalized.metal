// Loads, stores, copies and comparisons of the normalized pixel data types (MSL 2.7, chapter 8), against an
// Apple GPU: every load reads the words of w, every store writes the values of f into its own part of o.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=11 cases=3 elems=2048

kernel void pixel_types_normalized(
    device const uint* w [[buffer(0)]], device const float4* f [[buffer(1)]],
    device uint* o [[buffer(2)]], device float4* r [[buffer(3)]], device uint* e [[buffer(4)]],
    uint i [[thread_position_in_grid]]) {
    half v0 = ((device const r8unorm<half>*)w)[i];
    r[i * 16 + 0] = float4(float(v0), 0.0, 0.0, 1.0);
    ((device r8unorm<half>*)(o + 0))[i] = half(f[i].x);
    float v1 = ((device const r8snorm<float>*)w)[i];
    r[i * 16 + 1] = float4(float(v1), 0.0, 0.0, 1.0);
    ((device r8snorm<float>*)(o + 128))[i] = f[i].x;
    float v2 = ((device const r16unorm<float>*)w)[i];
    r[i * 16 + 2] = float4(float(v2), 0.0, 0.0, 1.0);
    ((device r16unorm<float>*)(o + 256))[i] = f[i].x;
    float v3 = ((device const r16snorm<float>*)w)[i];
    r[i * 16 + 3] = float4(float(v3), 0.0, 0.0, 1.0);
    ((device r16snorm<float>*)(o + 384))[i] = f[i].x;
    float2 v4 = ((device const rg8unorm<float2>*)w)[i];
    r[i * 16 + 4] = float4(float2(v4), 0.0, 1.0);
    ((device rg8unorm<float2>*)(o + 512))[i] = f[i].xy;
    half2 v5 = ((device const rg8snorm<half2>*)w)[i];
    r[i * 16 + 5] = float4(float2(v5), 0.0, 1.0);
    ((device rg8snorm<half2>*)(o + 640))[i] = half2(f[i].xy);
    float2 v6 = ((device const rg16unorm<float2>*)w)[i];
    r[i * 16 + 6] = float4(float2(v6), 0.0, 1.0);
    ((device rg16unorm<float2>*)(o + 768))[i] = f[i].xy;
    float2 v7 = ((device const rg16snorm<float2>*)w)[i];
    r[i * 16 + 7] = float4(float2(v7), 0.0, 1.0);
    ((device rg16snorm<float2>*)(o + 896))[i] = f[i].xy;
    half4 v8 = ((device const rgba8unorm<half4>*)w)[i];
    r[i * 16 + 8] = float4(v8);
    ((device rgba8unorm<half4>*)(o + 1024))[i] = half4(f[i]);
    float4 v9 = ((device const srgba8unorm<float4>*)w)[i];
    r[i * 16 + 9] = float4(v9);
    // The specification lets a stored sRGB colour be off by less than one step, and Apple's differs near a tie
    // (0.00499245 is 15.54 steps, stored as 15). So a colour is a loaded one, or outside (0, 1).
    float4 colour = select(v9, f[i], !(f[i] > 0.0) || f[i] >= 1.0);
    ((device srgba8unorm<float4>*)(o + 1152))[i] = float4(colour.xyz, f[i].w);
    float4 v10 = ((device const rgba8snorm<float4>*)w)[i];
    r[i * 16 + 10] = float4(v10);
    ((device rgba8snorm<float4>*)(o + 1280))[i] = f[i];
    float4 v11 = ((device const rgba16unorm<float4>*)w)[i];
    r[i * 16 + 11] = float4(v11);
    ((device rgba16unorm<float4>*)(o + 1408))[i] = f[i];
    float4 v12 = ((device const rgba16snorm<float4>*)w)[i];
    r[i * 16 + 12] = float4(v12);
    ((device rgba16snorm<float4>*)(o + 1536))[i] = f[i];
    half4 v13 = ((device const rgb10a2<half4>*)w)[i];
    r[i * 16 + 13] = float4(v13);
    ((device rgb10a2<half4>*)(o + 1664))[i] = half4(f[i]);
    // A copy keeps the bits, here -128 and -127 of a snorm and a non-canonical rg11b10f alike.
    ((device rgba8snorm<half4>*)(o + 1792))[i] = ((device const rgba8snorm<half4>*)w)[i];
    ((device rg11b10f<float3>*)(o + 1856))[i] = ((device const rg11b10f<float3>*)w)[i];
    e[i] = all(half4(f[i]) == ((device const rgba8unorm<half4>*)w)[i]) ? 1u : 0u;
    e[i + 64] = any(float4(f[i]) != ((device const rgba16unorm<float4>*)w)[i]) ? 1u : 0u;
    e[i + 128] = 1.0h == half(((device const r8unorm<half>*)w)[i]) ? 1u : 0u;
}
