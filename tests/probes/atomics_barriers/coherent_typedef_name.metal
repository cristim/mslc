// EXPECT: valid
// A typedef named coherent keeps the word as its name, and the module its memory model.
typedef int coherent; kernel void k(device int *o [[buffer(0)]]) { coherent c = 3; o[0] = c; }
// DISASM: OpMemoryModel PhysicalStorageBuffer64 GLSL450
