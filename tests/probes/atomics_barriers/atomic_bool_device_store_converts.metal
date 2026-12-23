// EXPECT: valid
// MSL 6.16.4.1: the value stored to an atomic_bool converts to bool first, so an int or a float leaves 0 or 1.
// DISASM-CAPTURE: (%[0-9]+) = OpINotEqual %bool %[0-9]+ %int_0[_0-9]*
// DISASM-CAPTURE: (%[0-9]+) = OpFUnordNotEqual %bool %[0-9]+ %float_0[_0-9]*
// DISASM-MATCH-CAPTURED: OpSelect %uint $1 %uint_1[_0-9]* %uint_0[_0-9]*
// DISASM-MATCH-CAPTURED: OpSelect %uint $2 %uint_1[_0-9]* %uint_0[_0-9]*
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_device_store_converts(device atomic_bool* p [[buffer(0)]], constant int& i [[buffer(1)]],
    constant float& f [[buffer(2)]])
{
    atomic_store_explicit(p, i, memory_order_relaxed);
    atomic_store_explicit(p + 1, f, memory_order_relaxed);
}
