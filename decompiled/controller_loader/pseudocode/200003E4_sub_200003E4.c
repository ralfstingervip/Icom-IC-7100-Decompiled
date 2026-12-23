// Function: sub_200003E4 @ 0x200003E4
int __fastcall sub_200003E4(int a1)
{
  int result; // r0

  result = sub_20000382();
  while ( result == 1 )
  {
    if ( !a1 )
      return 5;
    result = sub_20000382();
    --a1;
  }
  if ( a1 )
    return result;
  return 5;
}

