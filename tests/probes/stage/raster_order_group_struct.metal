// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: OpMemoryModel PhysicalStorageBuffer64 Vulkan
// DISASM: OpCapability VulkanMemoryModelDeviceScope
// DISASM: NonPrivatePointer
// DISASM: OpAtomicIAdd
// DISASM: OpFunctionParameter
// DISASM-MATCH: OpExecutionMode %[A-Za-z0-9_]+ PixelInterlockOrderedEXT.*OpExecutionMode %[A-Za-z0-9_]+ PixelInterlockOrderedEXT
// DISASM-NOT: Coherent
#include <metal_stdlib>
using namespace metal;

struct Counters { uint first; uint second; uint third; };

static void update(device Counters* counters, uint index) {
	Counters next = counters[index];
	next.first += 1;
	next.second += 2;
	next.third += 3;
	counters[index] = next;
}

fragment void orderedStruct(float4 position [[position]],
	device Counters& counters [[buffer(0), raster_order_group(0)]],
	device atomic_uint* total [[buffer(1)]]) {
	update(&counters, uint(position.x));
	atomic_fetch_add_explicit(total, 1u, memory_order_relaxed);
}

struct Arguments {
	device Counters* counters [[id(0), raster_order_group(0)]];
};

fragment void orderedArgumentBuffer(float4 position [[position]],
	constant Arguments& arguments [[buffer(0)]]) {
	update(arguments.counters, uint(position.x));
}
