// Function: sub_80330CC @ 0x080330CC
int __fastcall sub_80330CC(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_8033040();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_8033040();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}

