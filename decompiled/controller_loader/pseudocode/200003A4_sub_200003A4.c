// Function: sub_200003A4 @ 0x200003A4
int sub_200003A4()
{
  int result; // r0

  result = 4;
  if ( (*off_200003E0 & 1) != 0 )
    return 1;
  if ( (*off_200003E0 & 4) != 0 )
    return 2;
  if ( (*off_200003E0 & 0x10) != 0 )
    return 3;
  return result;
}

