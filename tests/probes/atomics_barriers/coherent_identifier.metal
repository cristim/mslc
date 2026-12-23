// EXPECT: valid
// coherent is a keyword only where it can qualify a type, so a source older than Metal 3.2 that names a
// variable or a field so still compiles, and its module keeps the GLSL450 memory model.
// DISASM: OpMemoryModel PhysicalStorageBuffer64 GLSL450
struct S { int coherent; };
kernel void k(device int *a [[buffer(0)]]) {
    int coherent = 1;
    S s;
    s.coherent = coherent & 3;
    coherent = coherent * s.coherent;
    a[0] = coherent * 2;
}
