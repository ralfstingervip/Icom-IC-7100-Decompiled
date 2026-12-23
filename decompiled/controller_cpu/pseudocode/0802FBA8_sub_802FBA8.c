// Function: sub_802FBA8 @ 0x0802FBA8
int __fastcall sub_802FBA8(_BYTE *a1)
{
  int v1; // r1
  int v2; // r2

  v1 = 0;
  v2 = (unsigned __int8)a1[1];
  if ( (unsigned int)(v2 - 33) < 0x5E )
  {
    v1 = 1128 * (*a1 != 47) + 134625984 + 12 * v2 - 396;
    if ( !**(_BYTE **)(1128 * (*a1 != 47) + 134625984 + 12 * v2 - 392) )
      return 134625996;
  }
  return v1;
}

