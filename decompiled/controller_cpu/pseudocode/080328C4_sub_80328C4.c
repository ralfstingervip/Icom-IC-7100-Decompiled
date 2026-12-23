// Function: sub_80328C4 @ 0x080328C4
int sub_80328C4()
{
  int v1; // [sp+0h] [bp-8h] BYREF

  word_20001F2A = 0;
  byte_20001F26 = 0;
  byte_20001F84 = 0;
  v1 = 16843047;
  sub_8033924(&v1);
  sub_8001A00(&USART3_SR, 0x25u, 1);
  HIBYTE(word_20001F8A) = 0;
  byte_20001FB0 = 0;
  byte_20001FB1 = 0;
  return v1;
}

