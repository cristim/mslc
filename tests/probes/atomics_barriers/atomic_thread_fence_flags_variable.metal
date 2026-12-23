// EXPECT: valid
// A fence over flags held at run time orders every memory mem_flags names.
// DISASM-MATCH: OpMemoryBarrier %uint_1(_[0-9]+)? %uint_2376(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  mem_flags f = mem_flags::mem_device;
  atomic_thread_fence(f, memory_order_seq_cst);
  o[t] = 1.0;
}
