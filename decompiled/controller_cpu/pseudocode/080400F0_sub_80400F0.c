// Function: sub_80400F0 @ 0x080400F0
void __fastcall sub_80400F0(unsigned int a1, int a2, int a3, _BYTE *a4, char *a5, unsigned __int8 *a6)
{
  if ( a1 )
  {
    if ( a1 == 2 )
    {
      sub_803F45C(a2, a3, a4, a5, a6);
    }
    else if ( a1 < 2 )
    {
      sub_803F890(a2, a6);
    }
  }
  else
  {
    sub_803FD7C(a2, a6);
  }
}

