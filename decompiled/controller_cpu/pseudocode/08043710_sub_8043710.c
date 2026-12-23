// Function: sub_8043710 @ 0x08043710
void __fastcall sub_8043710(int a1, _BYTE *a2, int a3)
{
  char *v3; // r9
  char v4; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  v3 = (char *)&dword_20001044 + 25 * a3;
  sub_802FD28((int)(v3 + 51), 20);
  byte_20001F0C = v4;
  dword_20001F08 = (int)(v3 + 51);
  byte_20001F0D = 0;
  byte_20001F04[0] = 7;
  JUMPOUT(0x8044CF4);
}

