// EXPECT: error no matching function for call to "f"
// A scoped enumeration converts to no other type ([dcl.enum]), an int underlying type included.
#include <metal_stdlib>
using namespace metal;
enum class E { A };
int f(int x) { return 1; }
int f(float x) { return 2; }
kernel void k(device int* out [[buffer(0)]]) { out[0] = f(E::A); }
