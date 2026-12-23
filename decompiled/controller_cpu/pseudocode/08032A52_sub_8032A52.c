// Function: sub_8032A52 @ 0x08032A52
_BYTE *__fastcall sub_8032A52(_BYTE *a1)
{
  _BYTE *result; // r0
  char *v2; // r1
  int v3; // r2
  char *v4; // r1
  char v5; // t1
  _BYTE *v6; // r0
  char v7; // t1
  char v8; // t1
  char v9; // t1

  *a1 = 73;
  result = a1 + 1;
  v2 = (char *)&unk_8032D75;
  v3 = 4;
  do
  {
    v5 = *v2;
    v4 = v2 + 1;
    *result = v5 ^ 0x55;
    v6 = result + 1;
    v7 = *v4++;
    *v6++ = v7 ^ 0x55;
    v8 = *v4++;
    *v6++ = v8 ^ 0x55;
    v9 = *v4;
    v2 = v4 + 1;
    *v6 = v9 ^ 0x55;
    result = v6 + 1;
    --v3;
  }
  while ( v3 );
  return result;
}

