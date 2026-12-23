// Function: sub_20000400 @ 0x20000400
int __fastcall sub_20000400(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_20000382();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_20000382();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}

