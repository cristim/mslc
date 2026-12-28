// EXPECT: valid
// A buffer declared "void*" is read and written through a cast (MoltenVK's index buffers).
#include <metal_stdlib>
using namespace metal;
template<typename T>
static inline void copy(device T* to, constant T* from) { to[0] = from[1]; }
kernel void k(device void* out [[buffer(0)]], constant void* in [[buffer(1)]], constant uint& wide [[buffer(2)]]) {
	if (wide) {
		copy(&((device uint*)out)[wide], &((constant uint*)in)[2]);
	} else {
		copy(&((device ushort*)out)[3], &((constant ushort*)in)[2]);
	}
}
