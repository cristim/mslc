// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// MSL 6.12: a helper tests the texture it was handed for null, by the Metal index the call passes (cristim/mslc#514).
// DISASM-MATCH: OpFunctionCall %bool %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_5[^0-9]
// DISASM-MATCH: OpFunctionParameter %uint[^_0-9A-Za-z]
// DISASM-MATCH: OpULessThan %bool %[0-9A-Za-z_]+ %uint_128
#include <metal_stdlib>
using namespace metal;
bool bound(texture2d<float> t) { return !is_null_texture(t); }
kernel void k(texture2d<float> in [[texture(5)]], device float* out [[buffer(0)]]) {
  out[0] = bound(in) ? 1.0 : 0.0;
}
