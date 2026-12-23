// Function: sub_8001E1E @ 0x08001E1E
int __fastcall sub_8001E1E(int result)
{
  *(_WORD *)result = -1;
  *(_BYTE *)(result + 2) = 2;
  *(_BYTE *)(result + 3) = 4;
  return result;
}

