// RUN: grid=8 local=8 cases=3
// ++ and -- whose value is used: a prefix step yields the new value and a postfix step the old one, on locals of
// several types, members, buffer elements and a member function that stores through items[size++]; a condition
// that steps. Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
struct Stack {
	int size;
	float items[4];
	void push(float v) { items[size++] = v; }
	float pop() { return items[--size]; }
};
kernel void k(device int* oi [[buffer(0)]], device float* of [[buffer(1)]], device uint* ou [[buffer(2)]],
	uint g [[thread_position_in_grid]]) {
	int y = int(g) + 3;
	int a = y++;
	int b = ++y;
	int c = y--;
	int d = --y;
	oi[g * 8 + 0] = a * 1000 + b * 100 + c * 10 + d;
	oi[g * 8 + 1] = y;
	uint u = g + 1u;
	uint ua = u++;
	ua = ua * 16u + u;
	uint ub = --u;
	ub = ub * 16u + u--;
	ou[g * 4 + 0] = ua;
	ou[g * 4 + 1] = ub + u;
	uchar uc = uchar(250u + g);
	uchar uc2 = uc++;
	uchar uc3 = ++uc;
	ou[g * 4 + 2] = uint(uc2) * 1000u + uint(uc3) * 10u + uint(uc);
	short s = short(g) - 4;
	short s2 = s--;
	oi[g * 8 + 2] = int(s2) * 100 + int(--s);
	float f = float(g) * 0.5f;
	float f2 = f++;
	float f3 = --f;
	of[g * 4 + 0] = f2 * 100.0f + f3 * 10.0f + f;
	Stack st;
	st.size = 0;
	st.push(float(g));
	st.push(2.0f);
	st.push(3.0f);
	of[g * 4 + 1] = st.pop() * 100.0f + st.pop() * 10.0f + float(st.size);
	int arr[4] = { 10, 20, 30, 40 };
	int i = 0;
	int e0 = arr[i++];
	int e1 = arr[i++];
	int e2 = arr[++i];
	oi[g * 8 + 3] = e0 + e1 + e2 + i;
	int total = 0;
	int n = 0;
	while (n++ < int(g) % 4 + 2) {
		total += n;
	}
	oi[g * 8 + 4] = total * 10 + n;
	int m = int(g);
	int t = (m++ > 3) ? m : -m;
	oi[g * 8 + 5] = t + (--m) * 10;
	int old = arr[1]++;
	oi[g * 8 + 6] = old * 100 + arr[1];
	oi[g * 8 + 7] = arr[1];
}
