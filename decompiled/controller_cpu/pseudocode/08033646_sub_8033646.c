// Function: sub_8033646 @ 0x08033646
int sub_8033646()
{
  if ( !HIBYTE(word_20013444) )
    return -25;
  if ( (unsigned __int8)byte_20013448 == 255 )
    return -43;
  ++byte_20013448;
  return 0;
}

