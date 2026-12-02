// EXPECT: valid
// A for initialiser may open with a type qualifier (const, constexpr, volatile) or an address space,
// as Apple accepts; it used to stop at "expected ; after a for initialiser". Each loop's variable is
// its own declaration, so the qualified ones are const where Apple says so.
// DISASM: OpLoopMerge
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]], uint gid [[thread_position_in_grid]])
{
    float t = 0;
    for (const uint i = 0; i < 1; ) { t += float(i); break; }
    for (const int a = 1, b = 2; t < float(a + b); ) { t += 1; }
    for (constexpr int c = 2; t < float(c); ) { t += 1; }
    for (volatile int v = 0; v < 2; ++v) { t += 1; }
    for (const float f = 0.5; t < f; ) { t += 1; }
    out[gid] = t;
}
