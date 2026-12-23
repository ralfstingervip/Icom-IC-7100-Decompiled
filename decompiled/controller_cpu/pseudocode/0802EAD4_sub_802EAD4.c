// Function: sub_802EAD4 @ 0x0802EAD4
unsigned __int8 *__fastcall sub_802EAD4(unsigned int a1, unsigned int a2, unsigned int a3)
{
  int v3; // r4

  v3 = 0;
  if ( a1 == 65 )
  {
    v3 = 13;
  }
  else if ( a1 >= 0x41 )
  {
    if ( a1 == 67 )
    {
      v3 = 15;
    }
    else if ( a1 >= 0x43 )
    {
      if ( a1 == 69 )
      {
        v3 = 17;
      }
      else if ( a1 < 0x45 )
      {
        v3 = 16;
      }
    }
    else
    {
      v3 = 14;
    }
  }
  return sub_8004596((int)&unk_802EB10 + 8 * v3, a2, a3, 0);
}

