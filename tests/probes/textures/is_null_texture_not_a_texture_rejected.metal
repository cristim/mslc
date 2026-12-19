// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error the argument of is_null_texture is not a texture parameter
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) {
  out[0] = is_null_texture(out) ? 1.0 : 0.0;
}
