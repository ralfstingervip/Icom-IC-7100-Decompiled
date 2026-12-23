// Function: sub_803A5D4 @ 0x0803A5D4
unsigned int __fastcall sub_803A5D4(unsigned __int8 *a1, unsigned __int8 *a2, char a3)
{
  unsigned int result; // r0
  bool v7; // zf
  int v8; // r0
  int v9; // r0
  int v10; // r1
  int v11; // r0
  char v12; // [sp+8h] [bp-18h] BYREF

  result = 0;
  v12 = 0;
  v7 = a1 == 0;
  if ( a1 )
    v7 = a2 == 0;
  if ( !v7 )
  {
    v8 = a2[9];
    if ( v8 == 1 )
    {
      v11 = sub_802FD88(*a2, *((_DWORD *)a2 + 1), a2[8], 0, 0);
      v10 = *a1;
      if ( (unsigned int)(v11 + v10) < 0xC9 )
      {
        v9 = v10 + (a1[2] >> 1) - (v11 >> 1);
        goto LABEL_12;
      }
    }
    else
    {
      if ( v8 != 2 )
      {
        LOBYTE(v9) = *a1;
        goto LABEL_12;
      }
      v9 = sub_802FD88(*a2, *((_DWORD *)a2 + 1), a2[8], 0, 0);
      v10 = *a1;
      if ( (unsigned int)(v9 + v10) < 0xC9 )
      {
        LOBYTE(v9) = a1[2] + v10 - v9;
LABEL_12:
        v12 = v9;
        return sub_8004BA0(*a2, *((char **)a2 + 1), a2[8], &v12, a1[1], a3);
      }
    }
    v12 = v10;
    return sub_8004BA0(*a2, *((char **)a2 + 1), a2[8], &v12, a1[1], a3);
  }
  return result;
}

