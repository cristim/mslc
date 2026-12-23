// EXPECT: valid
// DISASM: OpConstant %uint 1001
// Refs #579: the type after a leading attribute is no parameter name, so each pair is two templates and no
// redefinition (clang++ agrees). Neither is called: mslc reads no attribute before a parameter's type.
#include <metal_stdlib>
using namespace metal;
struct P { uint v; };
struct Q { uint w; };
template <typename T> uint gnu(T, __attribute__((unused)) P);
template <typename T> uint gnu(T, __attribute__((unused)) Q);
template <typename U> uint gnu(U a, __attribute__((unused)) P) { return 1001u; }
template <typename U> uint gnu(U a, __attribute__((unused)) Q) { return 2001u; }
template <typename T> uint std11(T, [[maybe_unused]] P);
template <typename T> uint std11(T, [[maybe_unused]] Q);
template <typename U> uint std11(U a, [[maybe_unused]] P) { return 3001u; }
template <typename U> uint std11(U a, [[maybe_unused]] Q) { return 4001u; }
kernel void template_redecl_attribute_type_valid(device uint *o [[buffer(0)]]) {
	o[0] = 1001u;
}
