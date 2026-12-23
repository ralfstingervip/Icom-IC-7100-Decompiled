// Function: sub_805F8E2 @ 0x0805F8E2
unsigned int sub_805F8E2()
{
  int v0; // r4
  int v1; // r5
  int v2; // r6
  int v3; // r7
  int v4; // r8
  unsigned int v5; // r3
  unsigned __int8 v6; // r0
  char v7; // r0
  const char *v8; // r0
  char v9; // r4
  _BYTE *v10; // r5
  unsigned __int8 **v11; // r6
  int v12; // r7
  unsigned int result; // r0
  unsigned __int8 *v14; // r0
  unsigned __int8 v15; // [sp+0h] [bp-68h] BYREF
  char v16; // [sp+1h] [bp-67h]
  char v17; // [sp+2h] [bp-66h]
  char v18; // [sp+3h] [bp-65h]
  char v19; // [sp+4h] [bp-64h] BYREF
  bool v20; // [sp+5h] [bp-63h] BYREF
  char v21[4]; // [sp+8h] [bp-60h] BYREF
  void *v22; // [sp+Ch] [bp-5Ch]
  unsigned __int8 v23; // [sp+10h] [bp-58h]
  char v24; // [sp+11h] [bp-57h]
  char v25; // [sp+12h] [bp-56h]
  _BYTE v26[8]; // [sp+14h] [bp-54h] BYREF
  _BYTE v27[76]; // [sp+1Ch] [bp-4Ch] BYREF

  v26[0] = (unsigned __int8)byte_20001363 >> 7;
  v0 = ((unsigned __int8)byte_20001363 >> 6) & 1;
  v26[1] = (byte_20001363 & 0x40) != 0;
  v1 = ((unsigned __int8)byte_20001363 >> 5) & 1;
  v26[2] = (byte_20001363 & 0x20) != 0;
  v2 = ((unsigned __int8)byte_20001363 >> 4) & 1;
  v26[3] = (byte_20001363 & 0x10) != 0;
  v3 = ((unsigned __int8)byte_20001363 >> 3) & 1;
  v26[4] = (byte_20001363 & 8) != 0;
  v4 = ((unsigned __int8)byte_20001363 >> 2) & 1;
  v26[5] = (byte_20001363 & 4) != 0;
  ((void (__fastcall *)(_BYTE *, void *, int))loc_80306A8)(v27, &unk_805FA48, 48);
  sub_80404A6(&v19, 0, &v20);
  v21[0] = v19;
  v25 = 0;
  v24 = 0;
  v6 = v26[0] != 0;
  if ( v0 )
    ++v6;
  if ( v1 )
    ++v6;
  if ( v2 )
    ++v6;
  if ( v3 )
    ++v6;
  if ( v4 )
    ++v6;
  v15 = 6;
  v16 = 19;
  v17 = -66;
  if ( v6 >= 6u )
    v7 = 105;
  else
    v7 = 91;
  v18 = v7;
  sub_803AC5C(&v15, 2u, 0, v5);
  v15 = 12;
  v16 = 23;
  v17 = -82;
  v18 = 12;
  if ( v21[0] == 3 )
  {
    v23 = 19;
    v8 = "Function is active.";
  }
  else
  {
    v23 = 18;
    v8 = (const char *)&unk_805FA8C;
  }
  v22 = (void *)v8;
  sub_803A5D4(&v15, (unsigned __int8 *)v21, 0);
  v9 = 0;
  v10 = v26;
  v11 = (unsigned __int8 **)v27;
  v12 = 6;
  do
  {
    result = (unsigned __int8)*v10;
    if ( *v10 )
    {
      v15 = 24;
      v16 = 14 * v9 + 37;
      v17 = -94;
      if ( v21[0] == 3 )
      {
        v23 = (unsigned __int8)sub_803071C(*v11);
        v14 = *v11;
      }
      else
      {
        v23 = (unsigned __int8)sub_803071C(v11[1]);
        v14 = v11[1];
      }
      v22 = v14;
      result = sub_803A5D4(&v15, (unsigned __int8 *)v21, 0);
      ++v9;
    }
    v11 += 2;
    ++v10;
    --v12;
  }
  while ( v12 );
  return result;
}

