// Function: sub_8033318 @ 0x08033318
int __fastcall sub_8033318(unsigned int a1)
{
  unsigned int v1; // r1

  v1 = a1;
  if ( a1 > 0xC )
    return -18;
  if ( HIBYTE(word_20013444) || HIBYTE(dword_20013440) == 1 )
  {
    if ( !a1 )
      return -18;
  }
  else if ( !a1 )
  {
    a1 = (unsigned __int16)word_2001344A;
    v1 = (unsigned __int16)word_2001344A;
  }
  if ( (byte_8066F14[a1] & 0xF0) != 0x40 )
    return -18;
  return v1;
}

