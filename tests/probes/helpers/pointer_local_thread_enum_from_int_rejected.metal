// EXPECT: error holds int
// A thread enum pointer cannot be initialized from an int array.
enum Mode { MA = 1, MB = 2 };
kernel void pointer_local_thread_enum_from_int_rejected(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    int a[2] = { 1, 2 };
    thread Mode* mp = a;
    out[i] = int(*mp);
}
