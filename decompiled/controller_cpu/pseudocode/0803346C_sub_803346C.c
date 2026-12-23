// Function: sub_803346C @ 0x0803346C
char __fastcall sub_803346C(char result, int a2, int a3, int a4)
{
  if ( a2 )
    *((_BYTE *)*(&off_8066F70 + a2) + 4) = result;
  else
    byte_20013464[0] = result;
  *(_BYTE *)(a4 + 5) = a2;
  *(_BYTE *)(a4 + 4) = a3;
  if ( a3 )
    *((_BYTE *)*(&off_8066F70 + a3) + 5) = result;
  return result;
}

