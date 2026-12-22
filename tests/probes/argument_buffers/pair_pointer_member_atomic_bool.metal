// EXPECT: valid
// An atomic_bool behind a pointer member of an argument buffer (#519, #544).
// DISASM-MATCH: OpAtomicStore %[0-9]+ %uint_1[_0-9]* %uint_0[_0-9]* %[0-9]+
// DISASM-MATCH: OpSelect %uint %[0-9]+ %uint_3[_0-9]* %uint_4
#include <metal_stdlib>
using namespace metal;
struct R { device atomic_bool* p; };
kernel void k(constant R& r [[buffer(0)]], device uint* o [[buffer(1)]]) {
	atomic_store_explicit(r.p, true, memory_order_relaxed);
	o[0] = atomic_load_explicit(r.p + 1, memory_order_relaxed) ? 3u : 4u;
}
