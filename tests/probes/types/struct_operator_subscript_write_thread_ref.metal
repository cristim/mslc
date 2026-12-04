// EXPECT: valid
// DISASM-NOT: OpFunctionCall
// DISASM-MATCH: OpStore %[0-9]+ %float_5
// Refs #470 Slice B1: writes through a non-const thread T& operator[] on a thread local are lowered by inlining the
// callee at the call site, so the store lands on the caller's own object (no helper function, no copy).
struct S {
    float v[4];
    float operator[](int i) const thread { return v[i]; }
    thread float& operator[](int i) thread { return v[i]; }
};
struct Inner { float val; };
struct Outer {
    Inner items[2];
    thread Inner& operator[](int i) thread { return items[i]; }
};
struct One {
    float m;
    thread float& operator[](int) thread { return m; }
};
kernel void struct_operator_subscript_write_thread_ref(device float* out [[buffer(0)]]) {
    S a = {{1.0f, 2.0f, 3.0f, 4.0f}};
    a[1] = 5.0f;
    a[2] += 2.0f;
    ++a[3];
    a[0]++;
    float x = (a[0] = 3.0f);
    Outer o = {{{1.0f}, {2.0f}}};
    o[1].val = 42.0f;
    One one = {1.0f};
    one[3] = 6.0f;
    out[0] = a.v[0] + a.v[1] + a.v[2] + a.v[3] + x + o.items[1].val + one.m;
}
