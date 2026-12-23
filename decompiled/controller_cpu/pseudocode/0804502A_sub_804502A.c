// Function: sub_804502A @ 0x0804502A
unsigned int __fastcall sub_804502A(unsigned int result)
{
  if ( result < 0x14 )
  {
    byte_20001EC8[result] = -1;
    byte_20001EDC[result] = 0;
    byte_20001EF0[result] = 0;
    byte_20001EB4[result] = 0;
  }
  return result;
}

