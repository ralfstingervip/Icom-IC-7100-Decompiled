// Function: sub_80048F2 @ 0x080048F2
unsigned int __fastcall sub_80048F2(unsigned __int8 *a1)
{
  unsigned int result; // r0
  unsigned __int8 *v2; // r1
  int v3; // r2

  result = a1[1] | (*a1 << 8);
  v2 = (unsigned __int8 *)&unk_8004934;
  v3 = 103;
  while ( (v2[3] | (v2[2] << 8)) < result )
  {
    v2 += 6;
    if ( !--v3 )
      goto LABEL_6;
  }
  if ( result >= (v2[1] | (*v2 << 8)) )
  {
    LOWORD(result) = result + *((_WORD *)v2 + 2) - _byteswap_ushort(*(_WORD *)v2);
    return (unsigned __int16)result;
  }
LABEL_6:
  LOWORD(result) = -1;
  return (unsigned __int16)result;
}

