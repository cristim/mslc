// EXPECT: valid; storage_mip_counts: k1 lists index 0 at 64; k2 lists index 2 at 64 and index 5 at 68, and its helper loads member 1. The helper is emitted per descriptor set, each reading its own entry point block.
#include <metal_stdlib>
using namespace metal;
struct Env { thread texture2d<uint, access::read_write>* t; };
uint levels(thread Env& e) { return e.t->get_num_mip_levels(); }
kernel void k1(texture2d<uint, access::read_write> a [[texture(0)]], device uint* o [[buffer(0)]]) {
  Env e; e.t = &a; o[0] = levels(e);
}
kernel void k2(texture2d<uint, access::read_write> b [[texture(5)]], texture2d<uint, access::read_write> c [[texture(2)]], device uint* o [[buffer(0)]]) {
  Env e; e.t = &b; o[0] = levels(e) + c.get_num_mip_levels();
}
