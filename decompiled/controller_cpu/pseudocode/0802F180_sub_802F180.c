// Function: sub_802F180 @ 0x0802F180
unsigned int __fastcall sub_802F180(char a1, unsigned __int8 a2)
{
  _BYTE v5[24]; // [sp+8h] [bp-18h] BYREF

  v5[0] = a1;
  sub_8030046(&byte_2000106F, 1);
  sub_8004BA0(2, &byte_2000106F, 1, v5, a2, 0);
  v5[0] = a1 + 6;
  sub_8030046(&byte_20001070, 1);
  sub_8004BA0(2, &byte_20001070, 1, v5, a2, 0);
  v5[0] = a1 + 13;
  sub_8030046(&byte_20001071, 1);
  sub_8004BA0(2, &byte_20001071, 1, v5, a2, 0);
  v5[0] = a1 + 15;
  sub_8030046(&byte_20001072, 1);
  sub_8004BA0(2, &byte_20001072, 1, v5, a2, 0);
  v5[0] = a1 + 21;
  sub_8030046(&byte_20001073, 1);
  sub_8004BA0(2, &byte_20001073, 1, v5, a2, 0);
  v5[0] = a1 + 27;
  sub_8030046(&byte_20001074, 1);
  return sub_8004BA0(2, &byte_20001074, 1, v5, a2, 0);
}

