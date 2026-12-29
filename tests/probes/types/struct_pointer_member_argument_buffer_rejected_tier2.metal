// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// The pointer is a GPU address, and the nested argument buffer keeps its resource handles in memory.
#include <metal_stdlib>
using namespace metal;
struct T { texture2d<float> d; };
struct M { device T *t; };
kernel void struct_pointer_member_argument_buffer_rejected(device float *o [[buffer(0)]], device M &m [[buffer(1)]])
{ o[0] = m.t->d.read(uint2(0)).x; }
