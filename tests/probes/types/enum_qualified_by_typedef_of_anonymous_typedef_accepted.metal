// EXPECT: valid
// DISASM: OpConstant %int 33
// Refs #560 (C++17 [dcl.typedef]/9): the typedef names the unnamed enum, so it qualifies its enumerators.
#include <metal_stdlib>
using namespace metal;
typedef enum { u = 22, v = 33 } T;
typedef T U;
kernel void enum_qualified_by_typedef_of_anonymous_typedef_accepted(device int *o [[buffer(0)]])
{
    o[0] = U::v;
}
