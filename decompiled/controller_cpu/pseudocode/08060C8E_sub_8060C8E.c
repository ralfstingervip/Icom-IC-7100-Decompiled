// Function: sub_8060C8E @ 0x08060C8E
int __fastcall sub_8060C8E(int a1, int a2, int a3, int a4)
{
  int v7; // r0
  char v8; // r7

  v7 = sub_8060D34(a1, a2, &unk_80611F4, 17);
  v8 = v7;
  if ( v7 == 111 )
  {
    *(_BYTE *)(a3 + 2) = sub_8060D34(a1, a2, &unk_806124C, 5);
LABEL_4:
    *(_BYTE *)(a3 + 1) = v8;
    return a4;
  }
  if ( v7 != 255 )
    goto LABEL_4;
  return a4;
}

