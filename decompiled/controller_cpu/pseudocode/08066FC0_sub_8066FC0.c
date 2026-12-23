// Function: sub_8066FC0 @ 0x08066FC0
int sub_8066FC0()
{
  int result; // r0
  int v1; // r4
  int v2; // r6
  int v3; // r7
  int v4; // r2
  int v5; // r1
  int v6; // r0
  int v7; // r0

  result = HIBYTE(word_20013444);
  if ( !HIBYTE(word_20013444) )
  {
    result = HIBYTE(dword_20013440);
    if ( !HIBYTE(dword_20013440) )
    {
      v1 = (unsigned __int16)word_2001344A;
      v2 = (int)*(&off_8066F70 + (unsigned __int16)word_2001344A);
      v3 = dword_8066F60[(unsigned __int16)word_2001344A];
      sub_80333F0();
      *(_BYTE *)(v2 + 6) = 16;
      sub_8033266((unsigned __int8)v1);
      LOBYTE(dword_20013440) = 0;
      byte_20013447 = 1;
      LOBYTE(word_20013444) = 0;
      byte_20013449 = -1;
      word_2001344A = 0;
      if ( *(_BYTE *)(v2 + 11) )
      {
        --*(_BYTE *)(v2 + 11);
        v4 = v3;
        v5 = v2;
      }
      else
      {
        v6 = *(_DWORD *)(v3 + 16);
        if ( !v6 )
          return sub_8040C7A();
        *(_BYTE *)*(&off_8066F70 + v6) = 0;
        v7 = *(_DWORD *)(v3 + 16);
        v1 = (unsigned __int8)byte_20013464[2 * v7];
        if ( v1 == v7 )
          return sub_8040C7A();
        sub_8033266((unsigned __int8)byte_20013464[2 * v7]);
        v4 = dword_8066F60[v1];
        v5 = (int)*(&off_8066F70 + v1);
      }
      sub_8040E68(v1, v5, v4);
      return sub_8040C7A();
    }
  }
  return result;
}

