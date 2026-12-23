// Function: sub_802EBA0 @ 0x0802EBA0
int __fastcall sub_802EBA0(int a1, unsigned int a2)
{
  unsigned int v2; // r2

  v2 = (unsigned __int8)(a2 - 32);
  if ( v2 < 0x60 )
  {
LABEL_17:
    if ( (byte_2000104D & 0x80) == 0 )
      return (unsigned __int8)v2;
    goto LABEL_18;
  }
  if ( a2 - 15 < 0x11 )
  {
    LOBYTE(v2) = a2 + 81;
    goto LABEL_17;
  }
  if ( a2 )
  {
    if ( a2 < 0xF )
    {
      LOBYTE(v2) = a2 + 112;
      goto LABEL_17;
    }
    if ( a2 >= 0xF0 && a2 != 255 )
    {
      LOBYTE(v2) = a2 - 113;
      goto LABEL_17;
    }
  }
  if ( (unsigned __int8)(a2 + 96) >= 0x40u )
  {
    LOBYTE(v2) = -1;
    goto LABEL_17;
  }
  if ( (byte_2000104D & 0x80) == 0 )
  {
    LOBYTE(v2) = 63;
    return (unsigned __int8)v2;
  }
  if ( a1 == 3 )
    LOBYTE(v2) = -1;
  else
    LOBYTE(v2) = a2 - 18;
LABEL_18:
  if ( a2 == 92 )
    LOBYTE(v2) = -114;
  return (unsigned __int8)v2;
}

