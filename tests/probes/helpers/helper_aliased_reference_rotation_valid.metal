// Another object as the argument.
// EXPECT: valid
// DISASM-MATCH: (%[0-9]+) = OpLoad %[A-Za-z0-9_]+ %[0-9]+[^=%]+%[0-9]+ = OpFunctionCall %void %[0-9]+ %[0-9]+ %[0-9]+[^ 0-9]
#include <metal_stdlib>
using namespace metal;
struct C { float x; float y;
    void rot(const thread C &o) { x = o.y; y = -o.x; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C a = { 1.0f, 2.0f };
    C b = a;
    a.rot(b);
    o[0] = uint(a.x + 2.0f * a.y + 8.0f);
}
