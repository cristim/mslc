// EXPECT: valid
// A conditional of a plain and a coherent pointer: auto takes a coherent pointer, and a cast or a dereference accepts it.
kernel void k(device uint *b [[buffer(0)]], coherent device uint *a [[buffer(1)]], constant uint &c [[buffer(2)]]) {
    auto p = c ? b : a;
    p[0] = 1;
    device uint *q = (device uint *)(c ? b : a);
    q[1] = *(c ? b : a);
}
// DISASM-NO-MATCH: Aligned [0-9]
