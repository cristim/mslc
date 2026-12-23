// EXPECT: valid
// DISASM: %int_11
// DISASM-NOT: %int_99
// f(int) is not viable for a scoped enumeration, so the template is the one candidate.
#include <metal_stdlib>
using namespace metal;
enum class E { A };
int f(int x) { return 99; }
template <typename T> int f(T x) { return 11; }
kernel void k(device int* out [[buffer(0)]]) { out[0] = f(E::A); }
