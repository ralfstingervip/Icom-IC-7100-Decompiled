// Function: sub_8031584 @ 0x08031584
int sub_8031584()
{
  int v0; // r4
  int v1; // r5
  int v2; // r6
  int v3; // r0
  int v4; // r0

  v0 = 0;
  v1 = sub_8033318();
  if ( v1 >= 0 )
  {
    v2 = (int)*(&off_8066F70 + v1);
    sub_80333F0();
    v3 = *(unsigned __int8 *)(v2 + 6);
    if ( v3 == 16 )
    {
      v0 = -41;
    }
    else if ( (v3 & 0x44) == 0x44 )
    {
      if ( (v3 & 0x80) != 0 )
        sub_803350C((unsigned __int8)v1);
      sub_8033356(v2, (unsigned __int8)v1);
    }
    else
    {
      v4 = *(unsigned __int8 *)(v2 + 10);
      if ( v4 == 255 )
        v0 = -43;
      else
        *(_BYTE *)(v2 + 10) = v4 + 1;
    }
    return sub_803340E(v0);
  }
  return v1;
}

