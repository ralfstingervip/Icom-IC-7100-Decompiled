// Function: sub_80330EC @ 0x080330EC
int __fastcall sub_80330EC(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_8033062();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_8033062();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}

