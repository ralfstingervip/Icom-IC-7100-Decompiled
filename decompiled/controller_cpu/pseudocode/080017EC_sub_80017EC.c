// Function: sub_80017EC @ 0x080017EC
int __fastcall sub_80017EC(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_800178E();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_800178E();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}

