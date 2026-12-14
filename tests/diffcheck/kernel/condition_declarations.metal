// RUN: grid=16 local=8 cases=3
// A declaration as the condition of an if, a while, a switch and a for, the C++17 init-statement of an if and a
// switch, and the range-based for over an array, with continue and break; compared with Apple by value. Every
// output is an int: a float would let a NaN pass a tolerance check.
#include <metal_stdlib>
using namespace metal;
struct S { int v[4]; };
constant int table[3] = { 7, 11, 13 };
int countdown(int n) {
    int sum = 0;
    while (int x = n) {
        n--;
        if (x == 3) continue;
        if (x == 9) break;
        sum += x;
    }
    return sum;
}
int classify(int n) {
    switch (int x = n % 4) {
        case 0: return 100;
        case 1: return 200 + x;
        default: return 300 + x;
    }
}
kernel void k(device int *o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
    const int n = int(g);
    int r0 = 0;
    if (int x = n % 3) { r0 = x * 10; } else { r0 = x - 1; }
    int r1 = 0;
    if (alignas(16) int x = n % 2) r1 = x + 5; else if (int y = n % 5) r1 = x + y * 100; else r1 = -7;
    int r2 = 0;
    if (int a = n + 1, b = a * 2; a < b - 3) { r2 = a + b; } else { r2 = a - b; }
    int r3 = 0;
    switch (int t = n * 3; t % 3 + n % 2) { case 0: r3 = t; break; case 1: r3 = -t; break; default: r3 = 5; }
    int r4 = 0;
    for (int i = n + 4; int x = i % 5; i--) {
        if (x == 2) continue;
        r4 += x * (i + 1);
    }
    int arr[5] = { n, n + 1, n * 2, 3, n % 4 };
    int r5 = 0;
    for (int a : arr) {
        if (a == 3) continue;
        if (a > 20) break;
        r5 = r5 * 3 + a;
    }
    int r6 = 0;
    for (alignas(16) auto a : table) r6 += a * (n + 1);
    S s = { { n, 2, n + 3, 4 } };
    int r7 = 0;
    for (const int a : s.v) { for (int b : table) { r7 += a * b; } }
    o[g * 10 + 0] = r0;
    o[g * 10 + 1] = r1;
    o[g * 10 + 2] = r2;
    o[g * 10 + 3] = r3;
    o[g * 10 + 4] = r4;
    o[g * 10 + 5] = r5;
    o[g * 10 + 6] = r6;
    o[g * 10 + 7] = r7;
    o[g * 10 + 8] = countdown(n);
    o[g * 10 + 9] = classify(n);
}
