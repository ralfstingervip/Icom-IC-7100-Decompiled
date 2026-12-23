// Function: sub_803DDD0 @ 0x0803DDD0
void sub_803DDD0()
{
  int v0; // r4
  char v1; // r5
  _DWORD *v2; // r8
  int v3; // r0
  int v4; // r1
  char v5; // r0
  unsigned __int8 v6; // [sp+8h] [bp-38h] BYREF
  char v7; // [sp+9h] [bp-37h]
  unsigned __int8 v8; // [sp+Ah] [bp-36h]
  char v9; // [sp+Bh] [bp-35h]
  __int16 v10; // [sp+Ch] [bp-34h] BYREF
  _BYTE v11[4]; // [sp+10h] [bp-30h] BYREF
  unsigned __int8 v12[4]; // [sp+14h] [bp-2Ch] BYREF
  _BYTE *v13; // [sp+18h] [bp-28h]
  unsigned __int8 v14; // [sp+1Ch] [bp-24h]
  char v15; // [sp+1Dh] [bp-23h]
  char v16; // [sp+1Eh] [bp-22h]

  v10 = 0;
  v16 = 0;
  v15 = 0;
  v0 = 0;
  v1 = 7;
  v2 = &dword_20001044;
  do
  {
    v6 = 10;
    v8 = -110;
    v9 = 29;
    v7 = v1;
    sub_803E2BE(&v6, (unsigned __int8)v0);
    v6 = 19;
    v7 += 9;
    v8 = 18;
    v9 = 0;
    v12[0] = 7;
    v14 = 3;
    v3 = *((unsigned __int8 *)v2 + 594);
    if ( v3 != 255 )
    {
      v4 = (v3 + 1) / 10;
      v11[0] = v4 + 48;
      if ( (_BYTE)v4 )
        v5 = (v3 + 1) % 10 + 48;
      else
        v5 = v3 + 49;
      v11[1] = v5;
      v11[2] = 58;
      v13 = v11;
      sub_8030046(v11, v14);
      sub_803A5D4(&v6, v12, 0);
    }
    v6 = 39;
    v8 = 114;
    v9 = 0;
    sub_80404A6(0, v12, 0);
    v14 = (unsigned __int8)sub_803071C((unsigned __int8 *)v2 + 595);
    v13 = (char *)v2 + 595;
    sub_803E4F4(12, (unsigned __int8)v0, v12, v8, (char *)&v10 + 1, &v10);
    sub_803A65E(&v6, v12, 0, HIBYTE(v10), v10);
    ++v0;
    v2 = (_DWORD *)((char *)v2 + 50);
    v1 += 28;
  }
  while ( v0 < 4 );
}

