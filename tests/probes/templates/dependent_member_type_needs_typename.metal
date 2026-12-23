// EXPECT: valid
// Refs #565 (C++17 [temp.res]; values from clang++ -std=c++17). Without typename a dependent S<T>::b is
// not a type: the first of each pair drops out (41-48). A value, the correct spelling and S<int>::b keep it (51-55).
// DISASM: OpConstant %uint 41
// DISASM: OpConstant %uint 42
// DISASM: OpConstant %uint 43
// DISASM: OpConstant %uint 44
// DISASM: OpConstant %uint 45
// DISASM: OpConstant %uint 46
// DISASM: OpConstant %uint 51
// DISASM: OpConstant %uint 52
// DISASM: OpConstant %uint 53
// DISASM: OpConstant %uint 54
// DISASM: OpConstant %uint 55
// DISASM: OpConstant %uint 47
// DISASM: OpConstant %uint 48
#include <metal_stdlib>
using namespace metal;
template <typename T> struct S { typedef uint b; };
template <typename T> struct V { enum { b = 3 }; };
template <typename T> struct K { static constexpr constant uint b = 3u; };
namespace N { template <typename T> struct Q { typedef uint b; }; }
template <typename T> struct P { typedef uint b; };
template <> struct P<uint> { enum { b = 3 }; };
template <typename T> enable_if_t<(sizeof(S<T>::b) > 0), uint> sized(uint v) { return 11u; }
template <typename T> uint sized(float v) { return 41u; }
template <typename T> enable_if_t<(alignof(S<T>::b) > 0), uint> aligned(uint v) { return 12u; }
template <typename T> uint aligned(float v) { return 42u; }
template <typename T> enable_if_t<(sizeof S<T>::b > 0), uint> bare(uint v) { return 13u; }
template <typename T> uint bare(float v) { return 43u; }
template <typename T> enable_if_t<(sizeof(S<T>::b(1u)) > 0), uint> cast(uint v) { return 14u; }
template <typename T> uint cast(float v) { return 44u; }
template <typename T> enable_if_t<(S<T>::b(1u) > 0), uint> call(uint v) { return 15u; }
template <typename T> uint call(float v) { return 45u; }
template <typename T> enable_if_t<(sizeof(P<T>::b) > 0), uint> special(uint v) { return 16u; }
template <typename T> uint special(float v) { return 46u; }
template <typename T> enable_if_t<(sizeof(typename S<T>::b) > 0), uint> typed(uint v) { return 51u; }
template <typename T> uint typed(float v) { return 61u; }
template <typename T> enable_if_t<(sizeof(V<T>::b) > 0), uint> enumr(uint v) { return 52u; }
template <typename T> uint enumr(float v) { return 62u; }
template <typename T> enable_if_t<(sizeof(K<T>::b) > 0), uint> data(uint v) { return 53u; }
template <typename T> uint data(float v) { return 63u; }
template <typename T> enable_if_t<(sizeof(P<T>::b) > 0), uint> specv(uint v) { return 54u; }
template <typename T> uint specv(float v) { return 64u; }
template <typename T> enable_if_t<(sizeof(S<int>::b) > 0), uint> fixed(uint v) { return 55u; }
template <typename T> uint fixed(float v) { return 65u; }
template <typename T, int N = sizeof(S<T>::b)> uint dflt(uint v) { return 17u; }
template <typename T> uint dflt(float v) { return 47u; }
template <typename T> enable_if_t<(sizeof(N::Q<T>::b) > 0), uint> spaced(uint v) { return 18u; }
template <typename T> uint spaced(float v) { return 48u; }
kernel void k(device uint *o [[buffer(0)]]) {
	o[0] = sized<int>(1u);
	o[1] = aligned<int>(1u);
	o[2] = bare<int>(1u);
	o[3] = cast<int>(1u);
	o[4] = call<int>(1u);
	o[5] = special<int>(1u);
	o[6] = typed<int>(1u);
	o[7] = enumr<int>(1u);
	o[8] = data<int>(1u);
	o[9] = specv<uint>(1u);
	o[10] = fixed<int>(1u);
	o[11] = dflt<int>(1u);
	o[12] = spaced<int>(1u);
}
