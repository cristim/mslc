// EXPECT: valid
// A reference names the place a pointer value points at when it is bound: a later step of the pointer does not move it.
#include <metal_stdlib>
using namespace metal;
struct Args { uint count; uint first; };
kernel void k(const device char* in [[buffer(0)]], device char* out [[buffer(1)]], constant uint& stride [[buffer(2)]],
	uint i [[thread_position_in_grid]]) {
	const device auto& src = *reinterpret_cast<const device Args*>(in + i * stride);
	device char* at = out + i * 16;
	device auto& a = *(device Args*)at;
	at += sizeof(Args);
	device Args& b = *(device Args*)at;
	device uint& last = ((device Args*)at)[1].first;
	a = src;
	b.first = src.count;
	last = a.first;
}
