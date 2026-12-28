// EXPECT: valid
// DISASM: ArrayStride 4
// "device auto* p" is a pointer to the type its initialiser points at; a const written in front holds for it.
#include <metal_stdlib>
using namespace metal;
struct Args { uint count; uint first; };
kernel void k(device char* out [[buffer(0)]], const device char* in [[buffer(1)]], constant uint* sizes [[buffer(2)]],
	uint i [[thread_position_in_grid]]) {
	device auto* p = reinterpret_cast<device uint*>(out + i * 256);
	const device auto* args = reinterpret_cast<const device Args*>(in);
	const device auto* read = p + 4;
	constant auto* size = sizes + 1;
	device auto* const last = p + 8;
	p[0] = args->first;
	p[1] = args[1].count + size[0] + read[1];
	++p;
	*last = 7;
}
