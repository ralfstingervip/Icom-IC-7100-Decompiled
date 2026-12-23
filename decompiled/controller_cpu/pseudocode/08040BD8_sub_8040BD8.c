// Function: sub_8040BD8 @ 0x08040BD8
int __fastcall sub_8040BD8(unsigned int a1)
{
  int v1; // r4
  int v2; // r0
  int v3; // r6
  int v4; // r5
  int v5; // r7
  int v6; // r0

  v1 = 0;
  v2 = sub_8033318(a1);
  v3 = v2;
  if ( v2 >= 0 )
  {
    v4 = (int)*(&off_8066F70 + v2);
    v5 = dword_8066F60[v2];
    sub_80333F0();
    if ( *(_BYTE *)(v4 + 6) == 16 )
    {
      sub_8040BB4((unsigned __int8)v3, v4, v5);
    }
    else
    {
      v6 = *(unsigned __int8 *)(v4 + 11);
      if ( v6 == 255 )
        v1 = -43;
      else
        *(_BYTE *)(v4 + 11) = v6 + 1;
    }
    return sub_803340E(v1);
  }
  return v3;
}

