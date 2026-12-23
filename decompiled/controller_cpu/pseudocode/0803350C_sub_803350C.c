// Function: sub_803350C @ 0x0803350C
int __fastcall sub_803350C(int a1)
{
  int result; // r0
  int v2; // r1

  result = (int)*(&off_8066F70 + a1);
  if ( *(_BYTE *)(result + 5) )
    *((_BYTE *)*(&off_8066F70 + *(unsigned __int8 *)(result + 5)) + 4) = *(_BYTE *)(result + 4);
  else
    byte_20013464[0] = *(_BYTE *)(result + 4);
  v2 = *(unsigned __int8 *)(result + 4);
  if ( *(_BYTE *)(result + 4) )
  {
    result = *(unsigned __int8 *)(result + 5);
    *((_BYTE *)*(&off_8066F70 + v2) + 5) = result;
  }
  return result;
}

