// Function: sub_8066EC6 @ 0x08066EC6
int sub_8066EC6()
{
  if ( (byte_2000104D & 0x40) != 0 )
  {
    if ( byte_2000104D < 0 )
      return 7;
    return 4;
  }
  if ( (byte_2000104D & 0x80) == 0 )
    return 4;
  return 7;
}

