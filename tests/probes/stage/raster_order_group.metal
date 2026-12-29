// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: OpCapability FragmentShaderPixelInterlockEXT
// DISASM: OpExtension "SPV_EXT_fragment_shader_interlock"
// DISASM: PixelInterlockOrderedEXT
// DISASM: OpBeginInvocationInterlockEXT
// DISASM: OpEndInvocationInterlockEXT
// DISASM-NO-MATCH: OpBeginInvocationInterlockEXT.*OpBeginInvocationInterlockEXT
// DISASM-NO-MATCH: OpEndInvocationInterlockEXT.*OpEndInvocationInterlockEXT
// DISASM: OpMemoryModel PhysicalStorageBuffer64 Vulkan
// DISASM-NOT: VulkanMemoryModelDeviceScope
// DISASM-NOT: Coherent
// DISASM: Aligned|NonPrivatePointer
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpConstant %uint 5
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpConstant %uint 18498
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpConstant %uint 10308
// DISASM-MATCH-CAPTURED: OpBeginInvocationInterlockEXT[^%A-Za-z0-9_]+OpMemoryBarrier $1 $2
// DISASM-MATCH-CAPTURED: OpMemoryBarrier $1 $3[^%A-Za-z0-9_]+OpEndInvocationInterlockEXT
// DISASM: MakeTexelVisible|NonPrivateTexel
// DISASM: MakeTexelAvailable|NonPrivateTexel
#include <metal_stdlib>
using namespace metal;

static void update(texture2d<uint, access::read_write> image, device uint* values, uint2 p) {
	uint v = image.read(p).x;
	image.write(v + 1, p);
	values[p.x] = values[p.x] * 3 + 1;
}

fragment void ordered(float4 position [[position]],
	texture2d<uint, access::read_write> image [[texture(0), raster_order_group(0)]],
	device uint* values [[buffer(0), raster_order_group(1)]]) {
	uint2 p = uint2(position.xy);
	update(image, values, p);
	if (p.x == 1) return;
	if (p.x == 2) discard_fragment();
	update(image, values, p);
}

struct AttachmentOutput {
	float4 value [[color(0), raster_order_group(2)]];
};

fragment AttachmentOutput attachment(float4 value [[color(0), raster_order_group(3)]]) {
	return { value };
}
