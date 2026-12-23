// EXPECT: valid
//
// Thirty constants, each the one before it twice: each is evaluated once, not once per read, which would be
// 2^30 additions.
constant float s [[function_constant(0)]];
constant float t0 = s + 1.0f;
constant float t1 = t0 + t0;
constant float t2 = t1 + t1;
constant float t3 = t2 + t2;
constant float t4 = t3 + t3;
constant float t5 = t4 + t4;
constant float t6 = t5 + t5;
constant float t7 = t6 + t6;
constant float t8 = t7 + t7;
constant float t9 = t8 + t8;
constant float t10 = t9 + t9;
constant float t11 = t10 + t10;
constant float t12 = t11 + t11;
constant float t13 = t12 + t12;
constant float t14 = t13 + t13;
constant float t15 = t14 + t14;
constant float t16 = t15 + t15;
constant float t17 = t16 + t16;
constant float t18 = t17 + t17;
constant float t19 = t18 + t18;
constant float t20 = t19 + t19;
constant float t21 = t20 + t20;
constant float t22 = t21 + t21;
constant float t23 = t22 + t22;
constant float t24 = t23 + t23;
constant float t25 = t24 + t24;
constant float t26 = t25 + t25;
constant float t27 = t26 + t26;
constant float t28 = t27 + t27;
constant float t29 = t28 + t28;
kernel void k(device float* out [[buffer(0)]]) { out[0] = t29; }
