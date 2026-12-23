// Function: sub_80647F6 @ 0x080647F6
int sub_80647F6()
{
  int result; // r0

  result = (unsigned __int8)byte_200017B4[0];
  if ( byte_200017B4[0] == 2 )
  {
    LOBYTE(byte_20001E24) = 4;
    return sub_8030E6A(1);
  }
  return result;
}

