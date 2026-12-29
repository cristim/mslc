// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// DISASM: OpAccessChain %_ptr_PhysicalStorageBuffer_ulong
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; };
kernel void k(constant R* r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r[1].a.read(uint2(0)); }
