// Function: sub_20000382 @ 0x20000382
int sub_20000382()
{
  int result; // r0

  result = 4;
  if ( (*off_200003DC[0] & 1) != 0 )
    return 1;
  if ( (*off_200003DC[0] & 4) != 0 )
    return 2;
  if ( (*off_200003DC[0] & 0x10) != 0 )
    return 3;
  return result;
}

