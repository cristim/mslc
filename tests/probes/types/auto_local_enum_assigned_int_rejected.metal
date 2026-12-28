// EXPECT: error the target of the assignment has the enum type E, and an integer does not convert to it
// The auto is an E, not an int (Apple rejects "e = 1" too).
enum E { A, B };
kernel void auto_local_enum_rejected(device float *o [[buffer(0)]]) {
  auto e = A;
  e = 1;
  o[0] = e;
}
