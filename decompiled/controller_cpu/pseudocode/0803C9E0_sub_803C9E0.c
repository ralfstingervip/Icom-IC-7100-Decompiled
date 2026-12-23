// Function: sub_803C9E0 @ 0x0803C9E0
unsigned __int8 *__fastcall sub_803C9E0(unsigned __int8 *result, int a2, int a3, int a4)
{
  unsigned __int8 *v4; // r5
  bool v6; // zf
  unsigned __int8 v7; // r0
  char v8[4]; // [sp+0h] [bp-20h] BYREF
  unsigned __int8 v9[4]; // [sp+4h] [bp-1Ch] BYREF
  int v10; // [sp+8h] [bp-18h]
  char v11; // [sp+Ch] [bp-14h]
  char v12; // [sp+Dh] [bp-13h]

  v4 = result;
  v6 = result == 0;
  if ( result )
    v6 = a3 == 0;
  if ( !v6 )
  {
    sub_803A48C(result, 38, a3, a4);
    if ( *(_BYTE *)(a3 + 4) )
      v7 = 3;
    else
      v7 = 7;
    v9[0] = v7;
    v8[0] = *v4 + 5;
    v8[1] = v4[1] + 5;
    v8[2] = -102;
    v8[3] = 12;
    v12 = 0;
    v11 = 70;
    v10 = a3 + 5;
    return (unsigned __int8 *)sub_803A76A(v8, v9, 6, 1);
  }
  return result;
}

