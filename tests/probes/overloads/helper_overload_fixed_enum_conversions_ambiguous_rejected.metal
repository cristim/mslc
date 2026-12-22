// EXPECT: error call to "f" is ambiguous
// An enum with underlying type uint does not promote to int or float: each is a conversion.
#include <metal_stdlib>
using namespace metal;
enum U : uint { u0 };
int f(int x) { return 1; }
int f(float x) { return 2; }
kernel void k(device int* out [[buffer(0)]]) { out[0] = f(u0); }
