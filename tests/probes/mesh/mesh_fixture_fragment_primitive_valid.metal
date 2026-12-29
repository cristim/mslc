// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// FLAG: --entry-point
// FLAG: shade
// DISASM: PerPrimitiveEXT
// REFLECT: "stage": "fragment"
#include <metal_stdlib>
using namespace metal;
struct V { float4 pos [[position]]; float2 uv; };
struct P { float4 color [[flat]]; bool culled [[primitive_culled]]; };
using TriMesh = metal::mesh<V, P, 4, 2, topology::triangle>;
[[mesh]] void metadataOnly(TriMesh m) { m.set_primitive_count(0); }
struct In { V v; P p; };
fragment float4 shade(In in [[stage_in]]) { return in.p.color * float4(in.v.uv, 1, 1); }
