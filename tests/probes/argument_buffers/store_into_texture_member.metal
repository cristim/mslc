// EXPECT: error which cannot be assigned
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; device float* p; };
kernel void k(constant R& s [[buffer(0)]], device R& d [[buffer(1)]]) { d.a = s.a; }
