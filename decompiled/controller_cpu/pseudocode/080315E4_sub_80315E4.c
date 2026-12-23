// Function: sub_80315E4 @ 0x080315E4
int sub_80315E4()
{
  int v0; // r0

  if ( HIBYTE(word_20001F12) >= 2u )
  {
    v0 = sub_80316FC();
    sub_80317C8(v0);
    HIBYTE(word_20001F12) = 0;
  }
  if ( (unsigned __int8)word_20001F16 >= 0xCu )
  {
    sub_803173C(0, 3);
    LOBYTE(word_20001F16) = 0;
  }
  if ( HIBYTE(word_20001F16) >= 0x18u )
  {
    sub_8031622();
    HIBYTE(word_20001F16) = 0;
  }
  return sub_8031650();
}

