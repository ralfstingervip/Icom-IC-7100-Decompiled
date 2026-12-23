// Function: sub_8030528 @ 0x08030528
unsigned int __fastcall sub_8030528(int a1, int a2)
{
  unsigned int v3; // r5
  unsigned __int8 v4; // r6
  signed int v5; // r7

  v3 = a2;
  v4 = 0;
  v5 = 0;
  if ( a2 >= 1 )
  {
    do
    {
      if ( sub_8030664(v5 + a1) == 1 )
      {
        if ( byte_2000104D < 0 )
        {
          if ( sub_80310E4(v5 + a1, &unk_80305F4, 2) )
            v4 = v5 + 2;
          LOBYTE(v5) = v5 + 1;
        }
      }
      else if ( *(_BYTE *)(v5 + a1) != 32 )
      {
        v4 = v5 + 1;
      }
      v5 = (unsigned __int8)(v5 + 1);
    }
    while ( v5 < (int)v3 );
  }
  if ( v3 > v4 )
    return v4;
  return v3;
}

