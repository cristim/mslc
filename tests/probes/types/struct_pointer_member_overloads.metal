// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float
// A pointer member chooses an overload by address space and deduces a function template's parameter; its
// pointee is written through a struct in constant memory.
struct T { float a; };
struct S { device T *t; constant T *c; device float *p; };
float f(device T *t) { return t->a; }
float f(constant T *t) { return t[1].a; }
template <typename U> U first(device U *p) { return p[0]; }
kernel void struct_pointer_member_overloads(constant S &s [[buffer(0)]])
{
    s.t->a = f(s.c) + f(s.t) + first(s.p);
    s.t[2].a++;
}
