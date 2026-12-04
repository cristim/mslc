// EXPECT: error has a user-defined copy operator=
// Apple synthesizes T's copy assignment to call S::operator=; mslc refuses rather than silently doing a raw copy.
struct S {
  float x;
  thread S& operator=(const thread S& o) thread { x = o.x + 1.0f; return *this; }
};
struct T { S s; float w; };
kernel void operator_copy_assignment_enclosing_struct_rejected(device float* o [[buffer(0)]]) {
  T t1{S{1.0f}, 2.0f}, t2{S{3.0f}, 4.0f};
  t1 = t2;
  o[0] = t1.s.x;
}
