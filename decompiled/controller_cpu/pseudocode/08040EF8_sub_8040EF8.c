// Function: sub_8040EF8 @ 0x08040EF8
void __fastcall __spoils<R1,R2,R3,R12> sub_8040EF8(_BYTE *a1, unsigned __int8 *a2, unsigned int a3)
{
  bool v3; // cf
  int v4; // r3
  int v5; // t1
  unsigned int v6; // r12
  unsigned int v7; // r1
  int v8; // t1
  int v9; // t1

  if ( (_DWORD)a2 << 30 )
  {
    if ( a3 < 4 )
    {
LABEL_11:
      if ( !a3 )
        return;
      do
      {
        v9 = *a2++;
        --a3;
        *a1++ = v9;
      }
      while ( v9 && a3 );
    }
    else
    {
      while ( 1 )
      {
        v8 = *a2++;
        --a3;
        *a1++ = v8;
        if ( !v8 )
          break;
        if ( !((_DWORD)a2 << 30) )
          goto LABEL_2;
      }
    }
  }
  else
  {
    while ( 1 )
    {
LABEL_2:
      v3 = a3 >= 4;
      a3 -= 4;
      if ( !v3 )
      {
        a3 += 4;
        goto LABEL_11;
      }
      v5 = *(_DWORD *)a2;
      a2 += 4;
      v4 = v5;
      v6 = (v5 - 16843009) & ~v5 & 0x80808080;
      if ( v6 )
        break;
      *(_DWORD *)a1 = v4;
      a1 += 4;
    }
    v7 = 24 - __clz(bswap32(v6));
    *(_DWORD *)a1 = (unsigned int)(v4 << v7) >> v7;
    a1 += 4;
  }
  if ( a3 )
    sub_8040B54((int)a1, a3, 0);
}

