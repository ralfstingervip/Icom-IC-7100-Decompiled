// Function: sub_802FC9C @ 0x0802FC9C
unsigned int __fastcall sub_802FC9C(int a1, unsigned __int8 a2, int a3, int a4)
{
  char v8[12]; // [sp+8h] [bp-20h] BYREF
  int v9; // [sp+14h] [bp-14h] BYREF

  v9 = a1;
  sub_8030648(v8, 5);
  sub_8030688(v8, a3, a4);
  sub_803002E(v8, 5);
  return sub_8004BA0(3, v8, 5, &v9, a2, 0);
}

