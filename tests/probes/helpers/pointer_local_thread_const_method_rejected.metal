// EXPECT: error is const or in constant memory
// Calling a non-const member function through a const thread struct pointer is rejected.
struct S {
    int n;
    void mut() { n = 1; }
};
kernel void pointer_local_thread_const_method_rejected(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    S ss[2] = { { 1 }, { 2 } };
    const thread S* cp = ss;
    cp->mut();
    out[i] = ss[0].n;
}
