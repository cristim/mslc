// EXPECT: valid
// Helpers nothing calls shadow the parameter, call a member function or pass it by reference.
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; float at(uint i) const { return p[i]; } };
float in(thread const S& s) { return s.p[0]; }
float a(S s) { { int s = 1; if (s) return 1; } return s.p[0]; }
float b(S s) { return s.at(0); }
float c(S s) { return in(s); }
kernel void k(device float* o [[buffer(0)]]) { o[0] = 1; }
