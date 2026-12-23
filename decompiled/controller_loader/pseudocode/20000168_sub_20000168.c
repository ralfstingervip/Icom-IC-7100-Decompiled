// Function: sub_20000168 @ 0x20000168
int __fastcall sub_20000168(int result, unsigned __int8 *a2, int a3, unsigned __int8 *a4)
{
  int v4; // r4
  int v5; // r0
  int v6; // r0
  unsigned __int8 *v7; // r2
  __int16 v8; // t1
  bool v9; // zf

  v4 = *a2;
  if ( *a2 )
  {
    if ( v4 == 1 )
    {
      if ( a3 == 4 )
      {
        LOWORD(v6) = 0;
        v7 = (_BYTE *)&unk_8000000;
        do
        {
          v8 = *v7++;
          v6 = (unsigned __int16)(v8 + v6);
        }
        while ( v7 < (unsigned __int8 *)off_200002C0 );
        if ( a2[2] + (a2[1] << 8) == v6 )
        {
          v5 = 251;
          return sub_20000026(v5);
        }
LABEL_11:
        sub_20000026(250);
        sub_20000042();
      }
    }
    else if ( v4 == 8 )
    {
      if ( a3 == 133 )
      {
        if ( sub_200000C8(result, a2, a4) )
          v5 = 250;
        else
          v5 = 251;
        return sub_20000026(v5);
      }
    }
    else
    {
      v9 = v4 == 15;
      if ( v4 == 15 )
        v9 = a3 == 3;
      if ( v9 )
      {
        result = a2[1];
        if ( result == 1 )
        {
          sub_20000026(69);
          sub_20000026(88);
          sub_20000026(73);
          sub_20000026(84);
          sub_20000026(32);
          __dsb(0xFu);
          *off_200002C4 = *off_200002C4 & 0x700 | dword_200002C8;
          __dsb(0xFu);
          while ( 1 )
            ;
        }
        if ( !a2[1] )
        {
          sub_20000026(82);
          sub_20000026(69);
          sub_20000026(83);
          sub_20000026(69);
          v5 = 84;
          return sub_20000026(v5);
        }
      }
    }
  }
  else if ( a3 == 133 )
  {
    if ( sub_2000007E(a2) == 4 )
    {
      v5 = 251;
      return sub_20000026(v5);
    }
    goto LABEL_11;
  }
  return result;
}

