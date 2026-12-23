// EXPECT: valid
// A struct named coherent keeps the word as its name, and the module its memory model.
struct coherent { int a; }; kernel void k(device int *o [[buffer(0)]]) { coherent c; c.a = 3; o[0] = c.a; }
// DISASM: OpMemoryModel PhysicalStorageBuffer64 GLSL450
