// Function: sub_803AC68 @ 0x0803AC68
int __fastcall sub_803AC68(int result, _BYTE *a2)
{
  unsigned __int8 *v2; // r4
  bool v4; // zf
  int v5; // r0
  int v6; // r0
  int v7; // r0
  int v8; // r0
  char v9; // r8
  char v10; // r0
  unsigned int v11; // r7
  int v12; // r0
  unsigned __int8 v13; // r0
  unsigned int v14; // r7
  int v15; // r3
  _BYTE v16[4]; // [sp+0h] [bp-88h] BYREF
  _DWORD *v17; // [sp+4h] [bp-84h]
  _DWORD v18[3]; // [sp+8h] [bp-80h] BYREF
  char v19; // [sp+16h] [bp-72h]

  v2 = (unsigned __int8 *)result;
  v4 = result == 0;
  if ( result )
    v4 = a2 == 0;
  if ( !v4 )
  {
    v5 = (char)a2[2] - (char)a2[1];
    if ( v5 < 0 )
      v5 = (char)a2[1] - (char)a2[2];
    result = v5 + 1;
    if ( v2[2] >= result )
    {
      v2[1] = 0;
      v6 = (char)a2[1];
      if ( v6 >= -14 )
      {
        if ( v6 >= 15 )
          a2[1] = 14;
      }
      else
      {
        a2[1] = -14;
      }
      v7 = (char)a2[2];
      if ( v7 >= -14 )
      {
        if ( v7 >= 15 )
          a2[2] = 14;
      }
      else
      {
        a2[2] = -14;
      }
      v8 = (char)a2[2] - (char)a2[1];
      if ( v8 < 0 )
        LOBYTE(v8) = v8 - 1;
      v9 = (char)v8 / 2;
      sub_8030648(v18, 0x64u);
      v10 = a2[1];
      v11 = (unsigned __int8)(v10 + (v2[2] >> 1) + v9 + 1);
      v12 = (unsigned __int8)(15 - v10);
      if ( *a2 )
        sub_8030688(v18, (int *)(v12 + 134526408), v11);
      else
        sub_8030688(v18, (int *)(v12 + 134526320), v11);
      v16[0] = v11;
      v13 = v2[2];
      v14 = (unsigned __int8)(v13 - v11);
      if ( *a2 )
        v15 = 134526408;
      else
        v15 = 134526320;
      sub_8030688(
        (_DWORD *)((char *)v18 + v16[0]),
        (int *)((unsigned __int8)(a2[1] + (v13 & 0xFE) + 59 - a2[2] - v13 + v9 + 1) + v15),
        v14);
      v19 |= 0xE0u;
      v17 = v18;
      v16[0] += v14;
      v16[1] = 1;
      sub_8004596((int)v16, *v2, v2[1], 0);
      result = (unsigned __int8)a2[3];
      if ( a2[3] )
        return (int)sub_8004596((int)&unk_804B634, (unsigned __int8)(*v2 + 27), v2[1], 0);
    }
  }
  return result;
}

