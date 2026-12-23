// Function: sub_80330B0 @ 0x080330B0
int __fastcall sub_80330B0(int a1)
{
  int result; // r0

  result = sub_8033040();
  while ( result == 1 )
  {
    if ( !a1 )
      return 5;
    result = sub_8033040();
    --a1;
  }
  if ( a1 )
    return result;
  return 5;
}

