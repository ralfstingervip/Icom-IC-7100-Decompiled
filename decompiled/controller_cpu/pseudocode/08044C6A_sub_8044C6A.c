// Function: sub_8044C6A @ 0x08044C6A
void __fastcall sub_8044C6A(int a1, int a2, _BYTE *a3)
{
  bool v3; // [sp+8h] [bp-20h] BYREF

  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  sub_80404A6(byte_20001F04, 0, &v3);
  if ( byte_20001F04[0] == 7 )
    byte_20001F04[0] = 6;
  JUMPOUT(0x8044CD6);
}

