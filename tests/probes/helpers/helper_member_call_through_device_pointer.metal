// p->f() on a device or constant pointer calls the member on the object pointed at.
// EXPECT: valid
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S { int v; int get() const device { return v; } void set(int x) device { v = x; } };
struct C { int v; int get() const constant { return v; } };

kernel void k(device S* s [[buffer(0)]], constant C* c [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    device S* p = s + i;
    p->set(c->get() + c[1].get());
    (s + i)->set(p->get());
    ((device S*)s)->set((s + 1)->get());
}
