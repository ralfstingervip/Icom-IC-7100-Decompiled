// Function: sub_80325A0 @ 0x080325A0
__int16 *sub_80325A0()
{
  int v0; // r2
  int v1; // r3
  int v2; // r2
  int v3; // r3
  int v4; // r0
  _BYTE v6[4]; // [sp+0h] [bp-28h] BYREF
  int v7; // [sp+4h] [bp-24h] BYREF
  __int16 v8; // [sp+8h] [bp-20h]
  __int16 v9; // [sp+Ah] [bp-1Eh]
  __int16 v10; // [sp+Ch] [bp-1Ch]
  _WORD v11[12]; // [sp+10h] [bp-18h] BYREF

  sub_8001CEE(2, 1);
  sub_80022AE((int)v11);
  v11[0] = 31;
  v11[2] = -1;
  sub_800203C(TIM3_CR1, (int)v11);
  v7 = 0;
  v8 = 1;
  v9 = 0;
  v10 = 0;
  sub_8002192(TIM3_CR1, (unsigned __int16 *)&v7, v0, v1);
  v7 = 131076;
  v8 = 2;
  v9 = 0;
  v10 = 0;
  sub_8002192(TIM3_CR1, (unsigned __int16 *)&v7, v2, v3);
  sub_800231E((__int16 *)TIM3_CR1, 1);
  sub_80022E4();
  sub_8002332((int)TIM3_CR1, 4);
  v6[0] = 29;
  v6[1] = 1;
  v6[2] = 1;
  v6[3] = 1;
  v4 = sub_8033924(v6);
  sub_8032692(v4);
  return sub_80022C0((__int16 *)TIM3_CR1, 1);
}

