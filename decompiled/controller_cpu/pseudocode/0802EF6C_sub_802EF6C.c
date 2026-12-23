// Function: sub_802EF6C @ 0x0802EF6C
int __fastcall sub_802EF6C(int a1, unsigned int a2, signed int a3, int a4, _BYTE *a5)
{
  int v5; // r6
  unsigned int v6; // r7
  int v7; // r6
  unsigned int v8; // r0
  _WORD v10[2]; // [sp+8h] [bp-20h] BYREF
  _WORD v11[14]; // [sp+Ch] [bp-1Ch] BYREF

  if ( a1 % a3 )
    a1 = (a3 + a1) / a3 * a3;
  v5 = ((unsigned __int16)a1 >> 1) + a3 * a4;
  v6 = (unsigned __int8)(v5 / (unsigned __int16)a1);
  if ( !(unsigned __int8)(v5 / (unsigned __int16)a1) )
    v6 = 1;
  v7 = v6;
  if ( v6 < 8 )
    v7 = 8;
  if ( a2 >= a3 )
  {
    if ( (int)a2 < (unsigned __int16)a1 - a3 )
    {
      v11[0] = a3;
      v11[1] = a1 - 2 * a3;
      v10[0] = 2 * v6;
      v10[1] = 2 * (a4 - v7 - v6);
      v8 = ((unsigned int)(unsigned __int8)((int (__fastcall *)(unsigned int, _WORD *, _WORD *, int, _DWORD, int))sub_8030754)(
                                             a2,
                                             v11,
                                             v10,
                                             2,
                                             0,
                                             1)
          + 1) << 16 >> 17;
    }
    else
    {
      LOBYTE(v8) = a4 - v7;
    }
  }
  else
  {
    LOBYTE(v8) = 0;
  }
  *a5 = v8;
  return v7;
}

