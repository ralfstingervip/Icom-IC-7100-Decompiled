// Function: sub_8040352 @ 0x08040352
signed int __fastcall sub_8040352(signed int result, int a2, _BYTE *a3)
{
  unsigned int v3; // r3
  int v4; // r4
  int v5; // r6
  int v6; // r7
  bool v7; // zf
  int v8; // r7
  int v9; // r6

  if ( (unsigned int)result < 0x2710 )
  {
    v3 = 0;
    v4 = 1000;
    v5 = 0;
    while ( 1 )
    {
      if ( !(result / v4) )
        goto LABEL_12;
      do
      {
        v6 = result / v4;
        if ( !v5 )
          goto LABEL_11;
        v7 = v6 == 0;
        if ( !v6 )
          v7 = v3 == 3;
        if ( v7 )
        {
          v8 = (unsigned __int8)*a3;
          *a3 = v8 + 1;
          *(_BYTE *)(v8 + a2) = result + 48;
        }
        else
        {
LABEL_11:
          v9 = (unsigned __int8)*a3;
          *a3 = v9 + 1;
          *(_BYTE *)(v9 + a2) = v6 + 48;
          result = (unsigned __int16)(result % v4);
          v5 = 1;
        }
LABEL_12:
        ++v3;
        v4 = (unsigned __int16)(v4 / 10);
        if ( v3 >= 4 )
          return result;
      }
      while ( v5 );
    }
  }
  return result;
}

