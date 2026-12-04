// EXPECT: error scoped enum Scoped
// Dereferencing a scoped-enum thread pointer does not implicitly convert to int.
enum class Scoped : int { A = 1, B = 2 };
kernel void pointer_local_thread_scoped_enum_int_rejected(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    Scoped s[2] = { Scoped::A, Scoped::B };
    thread Scoped* sp = s;
    int x = *sp;
    out[i] = x;
}
