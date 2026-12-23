// Function: sub_804500C @ 0x0804500C
unsigned int __fastcall sub_804500C(unsigned int result, char a2, char a3)
{
  if ( result < 0x14 )
  {
    byte_20001EC8[result] = 0;
    byte_20001EDC[result] = a3;
    byte_20001EF0[result] = a2;
    byte_20001EB4[result] = 0;
  }
  return result;
}

