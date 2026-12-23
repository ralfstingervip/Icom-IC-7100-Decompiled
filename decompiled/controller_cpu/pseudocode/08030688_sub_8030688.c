// Function: sub_8030688 @ 0x08030688
_DWORD *__fastcall sub_8030688(_DWORD *result, int *a2, unsigned int a3)
{
  char v3; // t1
  bool v4; // cf
  unsigned int i; // r2
  int v6; // r3
  int v7; // r4
  int v8; // r5
  int v9; // r12
  bool v10; // nf
  int v11; // r3
  int v12; // r12
  int v13; // t1
  __int16 v14; // t1
  int v15; // r3
  int v16; // r12
  _DWORD *v17; // r0

  if ( a3 )
  {
    if ( (_DWORD)a2 << 30 )
    {
      while ( 1 )
      {
        --a3;
        v3 = *(_BYTE *)a2;
        a2 = (int *)((char *)a2 + 1);
        *(_BYTE *)result = v3;
        result = (_DWORD *)((char *)result + 1);
        if ( !a3 )
          break;
        if ( !((_DWORD)a2 << 30) )
          goto LABEL_5;
      }
    }
    else
    {
LABEL_5:
      if ( (_DWORD)result << 30 )
      {
        v4 = a3 >= 8;
        for ( i = a3 - 8; v4; result = v17 + 1 )
        {
          v15 = *a2;
          v16 = a2[1];
          a2 += 2;
          v4 = i >= 8;
          i -= 8;
          *result = v15;
          v17 = result + 1;
          *v17 = v16;
        }
        v10 = (i & 4) != 0;
      }
      else
      {
        v4 = a3 >= 0x10;
        for ( i = a3 - 16; v4; result += 4 )
        {
          v6 = *a2;
          v7 = a2[1];
          v8 = a2[2];
          v9 = a2[3];
          a2 += 4;
          v4 = i >= 0x10;
          i -= 16;
          *result = v6;
          result[1] = v7;
          result[2] = v8;
          result[3] = v9;
        }
        v10 = (i & 4) != 0;
        if ( __CFSHL__(i, 29) )
        {
          v11 = *a2;
          v12 = a2[1];
          a2 += 2;
          *result = v11;
          result[1] = v12;
          result += 2;
        }
      }
      if ( v10 )
      {
        v13 = *a2++;
        *result++ = v13;
      }
      if ( __CFSHL__(i, 31) )
      {
        v14 = *(_WORD *)a2;
        a2 = (int *)((char *)a2 + 2);
        *(_WORD *)result = v14;
        result = (_DWORD *)((char *)result + 2);
      }
      if ( (i & 1) != 0 )
        *(_BYTE *)result = *(_BYTE *)a2;
    }
  }
  return result;
}

