// Function: App_ADC1_IRQHandler @ 0x08031A44
char *App_ADC1_IRQHandler()
{
  char *result; // r0

  result = byte_20001E04;
  byte_20001E04[0] = (unsigned __int16)word_20001E14 >> 4;
  byte_20001E05 = (unsigned __int16)word_20001E16 >> 4;
  byte_20001E06 = (unsigned __int16)word_20001E18 >> 4;
  byte_20001E07 = (unsigned __int16)word_20001E1A >> 4;
  byte_20001E08 = (unsigned __int16)word_20001E1C >> 4;
  byte_20001E09 = (unsigned __int16)word_20001E1E >> 4;
  byte_20001E0A = (unsigned __int16)word_20001E20 >> 4;
  byte_20001E0E = 1;
  return result;
}

