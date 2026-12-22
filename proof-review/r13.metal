// EXPECT error (a member function on an argument buffer uses it as a value; must not drop or misread it)
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> t; float v; float get() const constant { return v; } };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = r.get(); }
