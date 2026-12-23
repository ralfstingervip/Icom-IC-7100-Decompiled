// Function: sub_80643B8 @ 0x080643B8
int __fastcall sub_80643B8(int a1, int a2, int a3, int a4)
{
  sub_8064790();
  sub_80311C4();
  sub_8030E08();
  nullsub_2();
  __disable_irq();
  sub_8030688(&byte_20001E24, dword_8064828, 0x20u);
  __enable_irq();
  sub_8031886();
  sub_8031730();
  sub_80317C0();
  sub_8032514();
  sub_80325A0();
  sub_8044E0C();
  LOBYTE(word_20001F10) = 0;
  HIBYTE(word_20001F12) = 2;
  word_20001F16 = 6156;
  do
    sub_80315E4();
  while ( (unsigned __int8)word_20001F10 < 0x32u );
  LOBYTE(byte_20001E24) = sub_806442C();
  byte_20001FBA = 0;
  HIBYTE(word_20001F12) = 0;
  word_20001F16 = 0;
  return a4;
}

