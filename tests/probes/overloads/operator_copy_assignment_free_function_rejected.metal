// EXPECT: error operator= has to be a member function
// Apple: overloaded 'operator=' must be a non-static member function.
struct S { float x; };
S operator=(thread S& a, S b) { a.x = b.x; return a; }
kernel void operator_copy_assignment_free_function_rejected(device float* o [[buffer(0)]]) {
  o[0] = 1.0f;
}
