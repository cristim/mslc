// EXPECT: error has buffer members
// mslc limit: a struct with buffer members is flattened, so it is not a value or a helper's argument; a member is.
#include <metal_stdlib>
using namespace metal;
struct Foo { device float* p; };

static void put(Foo f) { f.p[0] = 1; }

kernel void k(Foo f)
{
	put(f);
}
