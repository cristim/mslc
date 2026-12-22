// o.x is read after x, the same member, is written.
// EXPECT: error writes it through the object it is called on before it reads "o"
#include <metal_stdlib>
using namespace metal;
struct C { float x; float y;
    void rot(const thread C &o) { x = o.y; y = -o.x; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C a = { 1.0f, 2.0f };
    a.rot(a);
    o[0] = uint(a.x + 2.0f * a.y + 8.0f);
}
