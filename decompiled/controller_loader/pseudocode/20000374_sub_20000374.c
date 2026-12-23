// Function: sub_20000374 @ 0x20000374
int __fastcall sub_20000374(int result)
{
  if ( result >= 0 )
    *off_200003DC[0] = result;
  else
    off_200003DC[0][16] = result;
  return result;
}

