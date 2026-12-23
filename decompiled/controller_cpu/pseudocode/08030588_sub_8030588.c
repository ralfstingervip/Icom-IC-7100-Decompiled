// Function: sub_8030588 @ 0x08030588
int __fastcall sub_8030588(int a1, int a2, int a3)
{
  int v6; // r6
  int v7; // r7
  int v8; // r0
  int v9; // r5
  int v10; // r0

  v6 = a2;
  v7 = 1;
  if ( !a1 )
    return 0;
  sub_802FD28(a1, a2);
  if ( v8 )
  {
    v9 = 0;
    if ( a2 >= 1 )
    {
      do
      {
        if ( sub_8030664(v9 + a1) == 1 )
        {
          if ( !sub_80310E4(v9 + a1, &unk_80305F4, 2) )
          {
            v6 -= 2;
            LOBYTE(v9) = v9 + 1;
          }
        }
        else
        {
          v10 = *(unsigned __int8 *)(v9 + a1);
          if ( v10 == 32 || a3 && a3 == v10 )
            --v6;
        }
        v9 = (unsigned __int8)(v9 + 1);
      }
      while ( v9 < a2 );
    }
    if ( (_BYTE)v6 )
      return 0;
  }
  return v7;
}

