// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: OpCapability FragmentShaderSampleInterlockEXT
// DISASM: SampleInterlockOrderedEXT
// DISASM: OpBeginInvocationInterlockEXT
// DISASM: OpEndInvocationInterlockEXT
#include <metal_stdlib>
using namespace metal;

fragment void orderedPerSample(uint sample [[sample_id]],
	device uint* values [[buffer(0), raster_order_group(0)]]) {
	values[sample] = values[sample] * 3 + 1;
}
