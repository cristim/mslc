// standard_attributes.macro.metal with every standard attribute taken out.
#include <metal_stdlib>
using namespace metal;

constant uint kOne = 1;
constant uint kTwo = 2, kThree = 3;
constant uint kTable[2] = { 1, 2 };
constant uint kSized[2] = { 3, 4 };

typedef uint Index;
typedef uint Count;
using Value = uint;

enum Mode { kOff, kOn = 4 };
enum class Kind : uint { a, b };

struct A {
	uint a;
	uint b;
	uint c[2];
	using Inner = uint;
	typedef uint Other;
	enum E { e0 };
	uint sum() const { return a + b; }
};

struct alignas(16) B {
	union { uint u; int s; };
};

template <typename T>
struct Box {
	T value;
};

struct Out {
	float4 position [[position]];
	float2 uv;
};

uint h(uint x, uint y) { return x + y; }
uint named(uint x) { return x; }
static inline uint old(uint x) { return x; }
template <typename T> T twice(T x) { return x + x; }

vertex Out vs(uint id [[vertex_id]]) {
	Out out;
	out.position = float4(float(id));
	out.uv = float2(0.0f);
	return out;
}

kernel void k(device uint *o [[buffer(0)]],
	uint g [[thread_position_in_grid]],
	constant uint &n [[buffer(1)]],
	device uint *p [[buffer(2)]]) {
	uint x = 1;
	uint y = 2, z = 3;
	const Index i = kOne;
	uint one[1] = { x };
	thread uint *q = &one[0];
	A s = { 1, 2, { 3, 4 } };
	uint arr[2] = { kTable[0], kSized[1] };
	typedef uint Local;
	typedef uint Local2;
	using Local3 = uint;
	Box<uint> box = { n };
	for (uint j = 0, l = 0; j < 2; ++j) {
		x += arr[j] + l;
	}
	for (uint e : arr) {
		x += e;
	}
	if (uint c = x) {
		x += c;
	}
	if (uint c2 = 1; x > c2) {
		x += 1;
	}
	Local l1 = kTwo + kThree;
	Local2 l2 = uint(Mode::kOn);
	Local3 l3 = uint(Kind::b);
	o[g] = h(x, y) + named(z) + old(i) + twice(*q) + s.sum() + box.value + l1 + l2 + l3 + p[0] + n;
}
