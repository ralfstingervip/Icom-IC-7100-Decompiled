// Function: sub_80022AE @ 0x080022AE
int __fastcall sub_80022AE(int result)
{
  *(_WORD *)(result + 4) = -1;
  *(_WORD *)result = 0;
  *(_WORD *)(result + 6) = 0;
  *(_WORD *)(result + 2) = 0;
  *(_BYTE *)(result + 8) = 0;
  return result;
}

