// Function: sub_802FCD8 @ 0x0802FCD8
void __fastcall sub_802FCD8(int a1, char *a2, int a3, unsigned __int8 a4, char a5, char a6)
{
  int v9; // r0
  char v10; // r6
  _BYTE v11[32]; // [sp+8h] [bp-20h] BYREF

  v9 = sub_802FD28(a2, a3);
  v10 = v9;
  if ( v9 )
  {
    v11[0] = a5 + ((201 - (unsigned int)(unsigned __int8)sub_802FD98(a1, a2, v9, 0, 0, 0)) >> 1);
    sub_8004BA0(a1, a2, v10, v11, a4, a6);
  }
  JUMPOUT(0x8030022);
}

