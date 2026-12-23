// Function: sub_802F270 @ 0x0802F270
void __fastcall sub_802F270(char a1, unsigned __int8 a2)
{
  char v2; // [sp+8h] [bp-18h] BYREF

  if ( (unsigned __int8)byte_2000107F >> 5 == 4 )
  {
    v2 = a1 - 16;
    sub_8004BA0(4, &byte_20001080, 5, &v2, a2, 1);
  }
  else
  {
    sub_802EAD4((unsigned __int8)byte_20001080, a1, (unsigned __int8)(a2 + 3));
    sub_802E3E8();
    sub_802E3E8();
  }
}

