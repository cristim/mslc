// EXPECT: error takes no struct or enum parameter
// Apple: overloaded 'operator+' must have at least one parameter of class or enumeration type.
float operator+(float a, float b) { return a - b; }
kernel void operator_free_without_struct_parameter_rejected(device float* o [[buffer(0)]]) {
  o[0] = 1.0;
}
