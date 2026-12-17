// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error is_null_texture is lowered on a texture parameter of the entry point itself
// A helper's texture parameter does not know which Metal index it was handed, so the test is refused there
// rather than answered for the wrong index.
#include <metal_stdlib>
using namespace metal;
bool bound(texture2d<float> t) { return !is_null_texture(t); }
kernel void k(texture2d<float> in [[texture(5)]], device float* out [[buffer(0)]]) {
  out[0] = bound(in) ? 1.0 : 0.0;
}
