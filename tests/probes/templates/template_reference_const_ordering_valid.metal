// EXPECT: valid
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 2001
// DISASM: OpConstant %uint 3001
// DISASM: OpConstant %uint 4001
// DISASM: OpConstant %uint 5001
// DISASM: OpConstant %uint 6001
// DISASM: OpConstant %uint 7001
// DISASM: OpConstant %uint 8001
// Refs #580 (C++17 [temp.deduct.partial]): for a const object "thread T &" deduces a const T, and both templates
// take a "const thread uint &"; the one that spells const is more specialised. A non-const object goes to
// "thread T &" ([over.ics.rank] 3.2.6), and an rvalue to "const thread T &". clang++ -std=c++17 stores
// 1001 2001 2001 3001 4001 5001 6001 7001 8001.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint f(thread T &a) { a += 1u; return 1001u; }
template <typename T> uint f(const thread T &) { return 2001u; }
template <typename T, typename U> uint two(thread T &, thread U &) { return 3001u; }
template <typename T, typename U> uint two(const thread T &, const thread U &) { return 4001u; }
template <typename T> struct B { T v; };
template <typename T> uint boxed(thread T &) { return 5001u; }
template <typename T> uint boxed(const thread B<T> &) { return 6001u; }
struct S {
	template <typename T> uint m(thread T &) const { return 7001u; }
	template <typename T> uint m(const thread T &) const { return 8001u; }
};
kernel void template_reference_const_ordering_valid(device uint *o [[buffer(0)]]) {
	uint x = 1u;
	const uint y = 2u;
	const B<uint> b = {1u};
	S s;
	o[0] = f(x);
	o[1] = f(y);
	o[2] = f(5u);
	o[3] = two(x, x);
	o[4] = two(y, y);
	o[5] = boxed(x);
	o[6] = boxed(b);
	o[7] = s.m(x);
	o[8] = s.m(y);
}
