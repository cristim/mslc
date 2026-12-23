// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %[^ ]+ 1 Offset 4
// DISASM-MATCH: OpMemberDecorate %[^ ]+ 2 Offset 8
// DISASM-MATCH: OpMemberDecorate %[^ ]+ 3 Offset 10
// DISASM-NOT: OpFConvert
// DISASM-NOT: OpConvertUToF
//
// MSL 2.7, table 2.6: the pixel data types have the size and alignment of their stored bits, in every
// address space; an assignment between two of one type copies them.
#include <metal_stdlib>
using namespace metal;

typedef rgba8unorm<half4> Colour;

struct S { r8unorm<half> a; rgb10a2<half4> b; rg8snorm<float2> c; rgba16unorm<float4> d; };
static_assert(sizeof(S) == 20 && alignof(S) == 4, "S");
static_assert(sizeof(r8snorm<float>) == 1 && alignof(r8snorm<float>) == 1, "r8snorm");
static_assert(sizeof(r16unorm<float>) == 2 && alignof(r16snorm<float>) == 2, "r16");
static_assert(sizeof(rg8unorm<half2>) == 2 && alignof(rg8unorm<half2>) == 1, "rg8");
static_assert(sizeof(rg16unorm<float2>) == 4 && alignof(rg16snorm<float2>) == 2, "rg16");
static_assert(sizeof(metal::srgba8unorm<half4>) == 4 && alignof(rgba8snorm<float4>) == 1, "rgba8");
static_assert(sizeof(rgba16snorm<float4>) == 8 && alignof(rgba16snorm<float4>) == 2, "rgba16");
static_assert(sizeof(rg11b10f<half3>) == 4 && alignof(rgb9e5<float3>) == 4, "packed float");

template <typename T> void copyAt(device T* to, constant T* from, uint i) { to[i] = from[i]; }

kernel void pixel_types_layout(device S *out [[buffer(0)]], constant S *in [[buffer(1)]],
    device Colour *colours [[buffer(2)]], constant Colour *source [[buffer(3)]],
    threadgroup Colour *shared_ [[threadgroup(0)]], uint i [[thread_position_in_grid]])
{
    S local = in[i];
    out[i] = local;
    Colour kept[2];
    kept[0] = source[i];
    shared_[0] = kept[0];
    auto again = shared_[0];
    colours[i] = again;
    copyAt(colours, source, i);
}
