// Function: sub_8045096 @ 0x08045096
int sub_8045096()
{
  int result; // r0

  SYST_CSR = 0;
  SYST_CVR = 0;
  sub_80450D0();
  SCB_SHPR3 = SCB_SHPR3 & 0xFFFFFF | 0xF0000000;
  sub_80450E4();
  SYST_RVR = 39319;
  result = 7;
  SYST_CSR = 7;
  return result;
}

