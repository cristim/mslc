// pack_*_to_snorm10a2 and unpack_snorm10a2_to_*, on float and half, against an Apple GPU.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=7 cases=3 elems=512

kernel void snorm10a2_fields(
    device const float4* f4 [[buffer(0)]], device uint* pf [[buffer(1)]],
    device const half4* h4 [[buffer(2)]], device uint* ph [[buffer(3)]],
    device const uint* w [[buffer(4)]],
    device float4* uf [[buffer(5)]], device half4* uh [[buffer(6)]],
    uint i [[thread_position_in_grid]]) {
    pf[i] = pack_float_to_snorm10a2(f4[i]);
    ph[i] = pack_half_to_snorm10a2(h4[i]);
    uf[i] = unpack_snorm10a2_to_float(w[i]);
    uh[i] = unpack_snorm10a2_to_half(w[i]);
}

// Every value of a 10-bit field (the first field takes 0 to 511, the second 512 to 1023, the third counts down)
// and every value of the 2-bit one (-2 and -1 are both -1).
kernel void snorm10a2_every_field(device float4* uf [[buffer(0)]], device half4* uh [[buffer(1)]],
    uint i [[thread_position_in_grid]]) {
    for (uint c = i; c < 512u; c += 64u) {
        const uint word = c | ((c + 512u) << 10) | ((1023u - c) << 20) | ((c & 3u) << 30);
        uf[c] = unpack_snorm10a2_to_float(word);
        uh[c] = unpack_snorm10a2_to_half(word);
    }
}

// Zeros, ends, inputs beyond them, infinities, a NaN, the only exact halfway inputs (+-0.5: 255.5 and, in the
// 2-bit field, 0.5) and values either side of a step's half, each in every place; then the words 0, 1, all ones,
// the alternating patterns and the most negative fields. Ties of the float product that are not exact ties are
// left out (known-issues.md: the product is rounded before roundeven). Apple packs a NaN as -511, or -1 in the
// 2-bit field (measured, safe and fast math).
kernel void snorm10a2_edges(device uint* pf [[buffer(0)]], device uint* ph [[buffer(1)]],
    device float4* uf [[buffer(2)]], device half4* uh [[buffer(3)]], uint i [[thread_position_in_grid]]) {
    const float f[16] = { 0.0f, -0.0f, 1.0f, -1.0f, 1.5f, -1.5f, INFINITY, -INFINITY, NAN, 0.5f, -0.5f,
        0.25f / 511.0f, 1.25f / 511.0f, -1.25f / 511.0f, 1.75f / 511.0f, -1.75f / 511.0f };
    const uint w[8] = { 0u, 1u, 0xFFFFFFFFu, 0x55555555u, 0xAAAAAAAAu, 0xA0080200u, 0x1FF7FDFFu, 0xE0180601u };
    const float4 v = float4(f[i % 16], f[(i + 1) % 16], f[(i + 2) % 16], f[(i + 3) % 16]);
    pf[i] = pack_float_to_snorm10a2(v);
    ph[i] = pack_half_to_snorm10a2(half4(v));
    uf[i] = unpack_snorm10a2_to_float(w[i % 8]);
    uh[i] = unpack_snorm10a2_to_half(w[i % 8]);
}
