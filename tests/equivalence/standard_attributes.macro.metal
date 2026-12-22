// C++17 [dcl.attr.unused], [dcl.attr.nodiscard], [dcl.attr.deprecated]: these change no result, so this is the
// module of standard_attributes.expanded.metal, which is the same program without them.
#include <metal_stdlib>
using namespace metal;

#define UNUSED [[maybe_unused]]

[[maybe_unused]] constant uint kOne = 1;
constant uint kTwo [[deprecated("x")]] = 2, kThree UNUSED = 3;
[[deprecated]] constant uint kTable[2] = { 1, 2 };
constant uint kSized [[maybe_unused]] [2] = { 3, 4 };

[[maybe_unused]] typedef uint Index;
typedef uint Count [[deprecated("old" " name")]];
using Value [[maybe_unused]] = uint;

enum [[nodiscard]] Mode { kOff [[maybe_unused]], kOn [[deprecated]] = 4 };
enum class [[deprecated("x"), maybe_unused]] Kind : uint { a, b [[maybe_unused]] };

struct [[deprecated]] A {
	[[maybe_unused]] uint a;
	uint b [[deprecated("x")]];
	[[deprecated]] uint c [[maybe_unused]] [2];
	using Inner [[maybe_unused]] = uint;
	typedef uint Other [[maybe_unused]];
	enum [[maybe_unused]] E { e0 [[maybe_unused]] };
	[[nodiscard]] uint sum() const { return a + b; }
};

struct alignas(16) [[maybe_unused]] B {
	union [[maybe_unused]] { uint u; int s; };
};

template <typename T>
struct [[nodiscard]] Box {
	[[maybe_unused]] T value;
};

struct Out {
	float4 position [[position, maybe_unused]];
	[[maybe_unused]] float2 uv;
};

[[nodiscard]] uint h([[maybe_unused]] uint x, uint y [[deprecated]]) { return x + y; }
uint named [[nodiscard]] (uint x UNUSED) { return x; }
[[deprecated("x"), nodiscard]] static inline uint old(uint x) { return x; }
template <typename T> [[nodiscard]] T twice([[maybe_unused]] T x) { return x + x; }

[[maybe_unused]] vertex Out vs([[maybe_unused]] uint id [[vertex_id]]) {
	Out out;
	out.position = float4(float(id));
	out.uv = float2(0.0f);
	return out;
}

[[nodiscard]] kernel void k([[maybe_unused]] device uint *o [[buffer(0)]],
	uint g [[thread_position_in_grid, maybe_unused]],
	constant uint &n [[maybe_unused]] [[buffer(1)]],
	device uint *p [[deprecated, buffer(2)]]) {
	[[maybe_unused]] uint x = 1;
	uint y [[maybe_unused]] = 2, z [[deprecated("x")]] = 3;
	UNUSED const Index i = kOne;
	uint one[1] = { x };
	[[maybe_unused]] thread uint *q = &one[0];
	[[maybe_unused]] A s = { 1, 2, { 3, 4 } };
	[[maybe_unused]] uint arr [[maybe_unused]] [2] = { kTable[0], kSized[1] };
	[[maybe_unused]] typedef uint Local;
	typedef uint Local2 [[maybe_unused]];
	using Local3 [[deprecated]] = uint;
	Box<uint> box = { n };
	for ([[maybe_unused]] uint j = 0, l UNUSED = 0; j < 2; ++j) {
		x += arr[j] + l;
	}
	for ([[maybe_unused]] uint e : arr) {
		x += e;
	}
	if ([[maybe_unused]] uint c = x) {
		x += c;
	}
	if ([[maybe_unused]] uint c2 = 1; x > c2) {
		x += 1;
	}
	Local l1 = kTwo + kThree;
	Local2 l2 = uint(Mode::kOn);
	Local3 l3 = uint(Kind::b);
	o[g] = h(x, y) + named(z) + old(i) + twice(*q) + s.sum() + box.value + l1 + l2 + l3 + p[0] + n;
}
