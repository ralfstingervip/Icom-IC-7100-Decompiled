// Function: sub_8005496 @ 0x08005496
int __fastcall sub_8005496(_DWORD *a1, int a2, int a3, unsigned __int8 a4, int a5, _BYTE *a6, char *a7)
{
  int v9; // r8
  int v10; // r0
  int v11; // r4
  int v12; // r0
  int result; // r0
  char v14; // r1

  if ( byte_20001DDC[2 * a5] == 255 )
  {
    v9 = sub_8005540(*((unsigned __int8 *)a1 + 4));
    if ( v9 )
    {
      v12 = sub_8005540(*(unsigned __int8 *)(a2 + 4));
      if ( v12 )
        LOBYTE(v9) = v9 + v12 - 1;
    }
    else
    {
      v10 = sub_802FD28(*a1, *((unsigned __int8 *)a1 + 5));
      sub_802FD98(*((unsigned __int8 *)a1 + 4), *a1, v10, 0, 0, 0);
      v11 = sub_8005540(*(unsigned __int8 *)(a2 + 4));
      if ( v11 )
        LOBYTE(v9) = v11 - 1 + sub_8005540(*((unsigned __int8 *)a1 + 4));
    }
    byte_20001DDC[2 * a5] = v9;
  }
  result = a4;
  if ( a4 >= (unsigned int)byte_20001DDC[2 * a5] )
  {
    result = 0;
    v14 = 0;
  }
  else
  {
    v14 = 1;
  }
  *a6 = result;
  *a7 = v14;
  return result;
}

