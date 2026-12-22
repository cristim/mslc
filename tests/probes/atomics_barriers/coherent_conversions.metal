// EXPECT: valid
// MSL 3.2 spec 4.8: a plain device pointer converts to a coherent one, casts drop and add coherent, and a
// coherent pointer can be bound to a reference, be a member of an argument buffer and a template's argument.
// DISASM: OpMemoryModel PhysicalStorageBuffer64 Vulkan
// DISASM-NO-MATCH: Aligned [0-9]
struct A { coherent device uint *p; };
void set(coherent device uint *p) { p[0] = 1; }
template <typename T> void first(device T *p) { p[0] = 3; }
kernel void k(device uint coherent *a [[buffer(0)]], device uint *b [[buffer(1)]], constant A &s [[buffer(2)]]) {
    set(a);
    set(b);
    s.p[0] = 4;
    first(a);
    device uint *p = (device uint *)a;
    coherent device uint *q = (coherent device uint *)b;
    q = b;
    q = p + 1;
    coherent device uint &r = a[2];
    auto t = a;
    r = *p + *q + *t + (p == q ? 1 : 0);
}
