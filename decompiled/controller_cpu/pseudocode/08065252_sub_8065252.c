// Function: sub_8065252 @ 0x08065252
int sub_8065252()
{
  char *v0; // r2
  int result; // r0
  char v2; // r1
  char v3; // r1

  v0 = (char *)dword_8065434[((unsigned __int8)byte_20001FBA - 24) / 2];
  result = (unsigned __int8)*v0;
  do
  {
    v2 = *v0;
    if ( ((unsigned __int8)byte_20001FBA - 24) % 2 )
      v3 = result - v2;
    else
      v3 = v2 - result;
  }
  while ( v3 < 5 );
  return result;
}

