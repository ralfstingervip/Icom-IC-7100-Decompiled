// Function: sub_20000420 @ 0x20000420
int __fastcall sub_20000420(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_200003A4();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_200003A4();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}

