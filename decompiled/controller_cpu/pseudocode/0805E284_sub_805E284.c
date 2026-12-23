// Function: sub_805E284 @ 0x0805E284
unsigned int sub_805E284()
{
  int v0; // r7
  unsigned int v1; // r3
  unsigned __int8 v2; // r0
  int v3; // r4
  char v4; // r5
  int v5; // r6
  char *v6; // r7
  unsigned int result; // r0
  unsigned __int8 v8; // [sp+0h] [bp-28h] BYREF
  char v9; // [sp+1h] [bp-27h]
  char v10; // [sp+2h] [bp-26h]
  char v11; // [sp+3h] [bp-25h]
  bool v12; // [sp+4h] [bp-24h] BYREF
  unsigned __int8 v13[4]; // [sp+8h] [bp-20h] BYREF
  int v14; // [sp+Ch] [bp-1Ch]
  unsigned __int8 v15; // [sp+10h] [bp-18h]
  char v16; // [sp+11h] [bp-17h]
  char v17; // [sp+12h] [bp-16h]

  v0 = sub_802EFF2(0, 0x55u, (unsigned __int8)byte_20001361);
  v17 = 0;
  v16 = 0;
  sub_80404A6(0, 0, &v12);
  if ( v12 )
    v2 = 7;
  else
    v2 = 3;
  v13[0] = v2;
  v8 = 6;
  v9 = 19;
  v10 = -66;
  v11 = 91;
  sub_803AC5C(&v8, 2u, 0, v1);
  v3 = 0;
  v4 = 25;
  v5 = 4;
  v6 = (char *)&unk_805E5E0 + 56 * v0;
  do
  {
    v8 = 12;
    v9 = v4;
    v10 = -82;
    v15 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v6[28 * v12 + v3]);
    v14 = *(_DWORD *)&v6[28 * v12 + v3];
    result = sub_803A5D4(&v8, v13, 0);
    v4 += 14;
    v3 += 4;
    --v5;
  }
  while ( v5 );
  return result;
}

