// EXPECT: rejected: discard_fragment() is not allowed within a vertex function (reached through two helpers)
#include <metal_stdlib>
using namespace metal;
static void a() { discard_fragment(); }
static void b() { a(); }
struct V { float4 p [[position]]; };
vertex V vs(uint v [[vertex_id]]) { b(); V o; o.p = float4(1); return o; }
