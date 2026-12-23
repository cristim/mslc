// EXPECT: valid
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 2001
// DISASM: OpConstant %uint 3001
// DISASM: OpConstant %uint 4001
// DISASM: OpConstant %uint 5015
// Refs #579 (C++17 [temp.over.link]): a declaration and a definition that differ only in parameter names,
// the template parameter's name, class or typename, a top-level const or (void) are one template.
// clang++ -std=c++17 stores 1015 2016 3017 4018 5019.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint unnamed(T, uint);
template <typename T> uint unnamed(T a, uint b) { return uint(a) + b + 1001u; }
template <typename T> uint renamed(T a, uint b);
template <class U> uint renamed(U x, uint y) { return uint(x) + y + 2001u; }
template <typename T> uint byValue(const T a, uint b);
template <typename T> uint byValue(T x, uint const b) { return uint(x) + b + 3001u; }
template <typename T> uint after(T const a, const uint b);
template <typename T> inline uint after(T a, uint b) { return uint(a) + b + 4001u; }
template <typename T> uint none(void);
template <typename T> uint none() { return uint(sizeof(T)) + 5015u; }
kernel void template_redecl_spelling_valid(device uint *o [[buffer(0)]]) {
	o[0] = unnamed(12u, 2u);
	o[1] = renamed(13u, 2u);
	o[2] = byValue(14u, 2u);
	o[3] = after(15u, 2u);
	o[4] = none<uint>();
}
