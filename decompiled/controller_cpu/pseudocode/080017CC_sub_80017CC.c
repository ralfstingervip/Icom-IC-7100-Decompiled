// Function: sub_80017CC @ 0x080017CC
int __fastcall sub_80017CC(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_800176C();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_800176C();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}

