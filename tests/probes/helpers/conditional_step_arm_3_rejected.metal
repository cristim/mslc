// EXPECT: error conditional expression names
// C++17 [expr.cond]: "g > 0u ? ++c.v : m" is an lvalue, so the reference sees what the later argument writes (#550). A step cannot
// be loaded again, and the value it had before would be wrong.
#include <metal_stdlib>
using namespace metal;
struct C { uint v; };
static uint rs(const thread uint &a, uint b) { return a * 10 + b; }
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  uint u = 1, m = 3; C c = { 1 };
  o[g] = rs(g > 0u ? ++c.v : m, c.v++) + m + c.v;
}
