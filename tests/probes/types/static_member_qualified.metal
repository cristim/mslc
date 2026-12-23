// EXPECT: valid
// MSL 1.5 (C++17 [class.static.data]): a constant static data member is named through its struct, also behind a
// namespace, a typedef, an alias and a leading "::". The file-scope "count" is another constant.
// DISASM-MATCH: OpStore %[0-9]+ %int_37(_[0-9]+)? Aligned
// DISASM-MATCH: OpStore %[0-9]+ %int_41(_[0-9]+)? Aligned
// DISASM-NO-MATCH: OpStore %[0-9]+ %int_99(_[0-9]+)? Aligned
#include <metal_stdlib>
using namespace metal;
constant int count = 99;
struct Limits { static constexpr constant int count = 37; float x; };
namespace ns { struct Inner { constant static int count = 41; }; }
typedef Limits Typedefed;
using Aliased = ns::Inner;
kernel void k(device int* o [[buffer(0)]]) {
	o[0] = Limits::count;
	o[1] = ::Limits::count;
	o[2] = Typedefed::count;
	o[3] = ns::Inner::count;
	o[4] = Aliased::count;
}
