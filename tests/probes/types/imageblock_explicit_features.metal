// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// REFLECT-COUNT: 4 "imageblock":
// REFLECT-COUNT: 4 "storage_element_size": 144
// REFLECT-NOT: "implicit_imageblock"
// DISASM: OpTypeArray
// DISASM: OpControlBarrier
// DISASM: OpImageWrite
#include <metal_stdlib>
using namespace metal;

struct PixelCell {
    half scalar [[raster_order_group(0)]];
    half2 pair [[raster_order_group(0)]];
    half3 triple [[raster_order_group(0)]];
    half4 colour [[raster_order_group(0)]];
    float depth [[raster_order_group(1)]];
    float2 motion [[raster_order_group(1)]];
    float3 normal [[raster_order_group(1)]];
    float4 position [[raster_order_group(1)]];
    r8unorm<half> r8u;
    r8snorm<float> r8s;
    r16unorm<float> r16u;
    r16snorm<float> r16s;
    rg8unorm<half2> rg8u;
    rg8snorm<float2> rg8s;
    rg16unorm<float2> rg16u;
    rg16snorm<float2> rg16s;
    rgba8unorm<half4> rgba8u;
    rgba8snorm<float4> rgba8s;
    srgba8unorm<half4> srgba8;
    rgba16unorm<float4> rgba16u;
    rgba16snorm<float4> rgba16s;
    rgb10a2<half4> rgb10;
    rg11b10f<half3> rg11;
    rgb9e5<float3> rgb9;
};

static_assert(sizeof(PixelCell) == 144, "imageblock element layout");

void fill(threadgroup_imageblock PixelCell* value) {
    value->scalar = 0.25h;
    value->pair = half2(0.25h, 0.5h);
    value->triple = half3(0.25h, 0.5h, 0.75h);
    value->colour = half4(0.0h, 0.25h, 0.5h, 1.0h);
    value->depth = 0.5f;
    value->motion = float2(0.25f, 0.5f);
    value->normal = float3(0.25f, 0.5f, 0.75f);
    value->position = float4(0.0f, 0.25f, 0.5f, 1.0f);
    value->r8u = 0.5h;
    value->r8s = -0.5f;
    value->r16u = 0.5f;
    value->r16s = -0.5f;
    value->rg8u = half2(0.25h, 0.75h);
    value->rg8s = float2(-0.5f, 0.5f);
    value->rg16u = float2(0.25f, 0.75f);
    value->rg16s = float2(-0.5f, 0.5f);
    value->rgba8u = half4(0.0h, 0.25h, 0.5h, 1.0h);
    value->rgba8s = float4(-1.0f, -0.5f, 0.5f, 1.0f);
    value->srgba8 = half4(0.0h, 1.0h, 0.0h, 1.0h);
    value->rgba16u = float4(0.0f, 0.25f, 0.5f, 1.0f);
    value->rgba16s = float4(-1.0f, -0.5f, 0.5f, 1.0f);
    value->rgb10 = half4(0.0h, 0.25h, 0.5h, 1.0h);
    value->rg11 = half3(0.25h, 0.5h, 1.0h);
    value->rgb9 = float3(0.25f, 0.5f, 1.0f);
}

kernel void slices(texture2d<float, access::write> scalarOut [[texture(0)]],
    texture2d<float, access::write> pairOut [[texture(1)]],
    texture2d<float, access::write> tripleOut [[texture(2)]],
    texture2d<float, access::write> colourOut [[texture(3)]],
    texture2d_array<float, access::write> arrayOut [[texture(4)]],
    device uint4* queries [[buffer(0)]], imageblock<PixelCell> block,
    ushort2 local [[thread_position_in_threadgroup]]) {
    fill(block.data(local));
    threadgroup_barrier(mem_flags::mem_threadgroup_imageblock);
    if (all(local == 0)) {
        scalarOut.write(block.slice(block.data(local)->scalar), uint2(0));
        scalarOut.write(block.slice(block.data(local)->depth), uint2(1, 0));
        pairOut.write(block.slice(block.data(local)->pair, ushort2(1)), uint2(0));
        pairOut.write(block.slice(block.data(local)->motion), uint2(1, 0));
        colourOut.write(block.slice(block.data(local)->colour), uint2(0));
        arrayOut.write(block.slice(block.data(local)->position, ushort2(1)), uint2(0), 1);
        queries[0] = uint4(block.get_width(), block.get_height(), block.get_num_samples(), block.get_num_colors());
    }
}

kernel void explicitLayout(imageblock<PixelCell, imageblock_layout_explicit> block,
    ushort2 local [[thread_position_in_threadgroup]]) {
    fill(block.data(local));
}

kernel void imageblockData(threadgroup_imageblock PixelCell* data [[imageblock_data]]) {
    fill(data);
}

kernel void pixelRoundTrip(device float4* out [[buffer(0)]], imageblock<PixelCell> block,
    ushort2 local [[thread_position_in_threadgroup]]) {
    threadgroup_imageblock PixelCell* value = block.data(local);
    fill(value);
    threadgroup_barrier(mem_flags::mem_threadgroup_imageblock);
    if (all(local == 0)) {
        out[0] = float4(float(value->r8u), 0.0f, 0.0f, 1.0f);
        out[1] = float4(float(value->r8s), 0.0f, 0.0f, 1.0f);
        out[2] = float4(float(value->r16u), 0.0f, 0.0f, 1.0f);
        out[3] = float4(float(value->r16s), 0.0f, 0.0f, 1.0f);
        out[4] = float4(float2(value->rg8u), 0.0f, 1.0f);
        out[5] = float4(float2(value->rg8s), 0.0f, 1.0f);
        out[6] = float4(float2(value->rg16u), 0.0f, 1.0f);
        out[7] = float4(float2(value->rg16s), 0.0f, 1.0f);
        out[8] = float4(half4(value->rgba8u));
        out[9] = float4(value->rgba8s);
        out[10] = float4(half4(value->srgba8));
        out[11] = float4(value->rgba16u);
        out[12] = float4(value->rgba16s);
        out[13] = float4(half4(value->rgb10));
        out[14] = float4(float3(half3(value->rg11)), 1.0f);
        out[15] = float4(float3(value->rgb9), 1.0f);
    }
}
