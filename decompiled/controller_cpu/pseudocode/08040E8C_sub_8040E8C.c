// Function: sub_8040E8C @ 0x08040E8C
int __fastcall sub_8040E8C(int result)
{
  __asm { MSR.W   BASEPRI, R0 }
  return result;
}

