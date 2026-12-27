// EXPECT: error brace elision into the array member a of Q
//
// Apple accepts Q q{1, 2, 3, 4, 5}; mslc asks for the braces around an array of arrays.
struct Q { int a[2][2]; int s; };

kernel void array_member_brace_init_elision_rows_rejected(device int *o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
  Q q{1, 2, 3, 4, 5};
  o[i] = q.s;
}
