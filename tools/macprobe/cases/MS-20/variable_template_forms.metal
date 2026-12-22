// MS-20: variable template forms //! grid 1; buffer 0 uint 4 0
template <typename T> constant constexpr T two = T(2);
template <> constant constexpr float two<float> = 2.5f;
template <typename T, int N = 3> constant constexpr int len = N * sizeof(T);
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { uint a[two<int>] = {4, 5}; o[0] = a[1]; o[1] = uint(two<float> * 10); o[2] = len<float>; o[3] = len<char, 9>; }
