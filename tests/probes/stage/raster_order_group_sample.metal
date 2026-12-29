// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: OpCapability FragmentShaderSampleInterlockEXT
// DISASM: SampleInterlockOrderedEXT
// DISASM: OpBeginInvocationInterlockEXT
// DISASM: OpEndInvocationInterlockEXT
// DISASM: OpMemoryModel PhysicalStorageBuffer64 Vulkan
// DISASM-NOT: VulkanMemoryModelDeviceScope
// DISASM-NOT: Coherent
// DISASM: Aligned|NonPrivatePointer
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpConstant %uint 5
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpConstant %uint 18498
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpConstant %uint 10308
// DISASM-MATCH-CAPTURED: OpBeginInvocationInterlockEXT[^%A-Za-z0-9_]+OpMemoryBarrier $1 $2
// DISASM-MATCH-CAPTURED: OpMemoryBarrier $1 $3[^%A-Za-z0-9_]+OpEndInvocationInterlockEXT
#include <metal_stdlib>
using namespace metal;

fragment void orderedPerSample(uint sample [[sample_id]],
	device uint* values [[buffer(0), raster_order_group(0)]]) {
	values[sample] = values[sample] * 3 + 1;
}
