// EXPECT: error a threadgroup pointer parameter takes only a threadgroup local array yet
// Apple accepts a kernel's threadgroup argument; helper pointer parameters do not take one yet (known-issues).
#include <metal_stdlib>
using namespace metal;
kernel void k(threadgroup float* t [[threadgroup(0)]]) {
	simdgroup_float8x8 m;
	simdgroup_load(m, t);
}
