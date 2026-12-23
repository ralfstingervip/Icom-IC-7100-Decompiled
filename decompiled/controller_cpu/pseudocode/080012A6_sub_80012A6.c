// Function: sub_80012A6 @ 0x080012A6
int __fastcall sub_80012A6(_BYTE *a1)
{
  unsigned __int8 v2; // r5

  v2 = 0;
  if ( *a1 != 99 && sub_8001118("CTCSS AGC", "P-SCAN ON", 10) )
  {
    if ( *a1 != 20 || sub_8001118("CTCSS AGC", "TSQL DTCS", 10) )
    {
      if ( *a1 != 30 || sub_8001118("CTCSS AGC", "CTCSS AGC", 10) )
        *a1 = 10;
      else
        *a1 = 30;
    }
    else
    {
      *a1 = 20;
    }
  }
  else
  {
    *a1 = 99;
  }
  if ( *a1 == 10 )
    return 1;
  return v2;
}

