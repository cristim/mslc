// EXPECT: valid
// device qualified member functions take the object by its address.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float x[4]; int n;
    float get(int i) const device { return x[i]; }
    void set(int i, float v) device { x[i] = v; }
    int bump() device { n += 1; return n; }
    void copy(int i) device { set(i, get(0)); }
};
kernel void member_device_qualified(device S *s [[buffer(0)]], device S &one [[buffer(1)]],
    const device S &read [[buffer(2)]], device float *o [[buffer(3)]]) {
    s[0].set(1, s[0].get(0) + 1);
    (*s).copy(2);
    one.set(3, read.get(1));
    o[0] = one.bump() + s[1].bump();
}
