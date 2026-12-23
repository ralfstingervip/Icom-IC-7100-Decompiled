// Function: sub_803A76A @ 0x0803A76A
int __fastcall sub_803A76A(char *a1, unsigned __int8 *a2, int a3, char a4)
{
  int v6; // r6
  int result; // r0
  unsigned __int8 v9; // r7
  char v10; // r9
  bool v11; // zf
  char *v12; // r10
  bool v13; // zf
  unsigned __int8 v14; // [sp+8h] [bp-28h] BYREF

  v6 = a3;
  result = 0;
  v14 = 0;
  v9 = a2[8];
  v10 = *a1;
  v11 = a1 == 0;
  if ( a1 )
    v11 = a2 == 0;
  if ( !v11 )
  {
    v12 = (char *)*((_DWORD *)a2 + 1);
    v13 = v12 == 0;
    if ( v12 )
      v13 = a3 == 0;
    if ( !v13 )
    {
      do
      {
        sub_802FD88(*a2, (int)v12, a2[8], (unsigned __int8)a1[2], (int)&v14);
        LOBYTE(result) = v14;
        if ( v9 <= (unsigned int)v14 )
          LOBYTE(result) = v9;
        v14 = result;
        result = (unsigned __int8)result;
        if ( !(_BYTE)result )
          break;
        sub_8004BA0(*a2, v12, v14, a1, a1[1], 0);
        *a1 = v10;
        a1[1] += a1[3] + a4;
        result = v14;
        v12 += v14;
        v9 -= v14;
        --v6;
      }
      while ( v6 );
    }
  }
  return result;
}

