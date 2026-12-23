// Function: sub_8045078 @ 0x08045078
char *sub_8045078()
{
  if ( (SYST_CSR & 0x10000) != 0 )
    sub_8033646();
  ++word_20001FAA;
  return sub_8044E3A();
}

