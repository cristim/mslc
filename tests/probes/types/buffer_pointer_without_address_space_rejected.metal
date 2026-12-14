// EXPECT: error pointer type must have explicit address space qualifier
kernel void buffer_pointer_without_address_space_rejected(float* p)
{ float x = p[0]; }
