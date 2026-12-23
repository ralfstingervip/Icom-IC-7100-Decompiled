// Function: sub_802FD28 @ 0x0802FD28
void __fastcall sub_802FD28(int a1, int a2)
{
  int v4; // r7

  v4 = 0;
  if ( a2 >= 1 )
  {
    do
    {
      if ( sub_8030650(v4 + a1) )
      {
        if ( byte_2000104D < 0 )
          sub_80310E4(v4 + a1, &unk_802FD84, 2);
        LOBYTE(v4) = v4 + 1;
      }
      v4 = (unsigned __int8)(v4 + 1);
    }
    while ( v4 < a2 );
  }
  JUMPOUT(0x8030582);
}

