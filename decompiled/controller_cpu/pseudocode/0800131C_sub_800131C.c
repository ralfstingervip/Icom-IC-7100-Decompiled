// Function: sub_800131C @ 0x0800131C
int __fastcall sub_800131C(unsigned __int8 *a1, int a2)
{
  int i; // r2
  int v3; // r3
  int v4; // t1
  bool v6; // zf

  for ( i = 0; a2; --a2 )
  {
    i *= 16;
    v4 = *a1++;
    v3 = v4;
    if ( (unsigned int)(v4 - 48) >= 0xA )
    {
      v6 = v3 == 45;
      if ( v3 != 45 )
        v6 = v3 == 46;
      if ( !v6 )
        return 0;
    }
    else
    {
      i += v3 - 48;
    }
  }
  return i;
}

