// Function: sub_803387A @ 0x0803387A
int __fastcall sub_803387A(int result, int a2)
{
  *(_DWORD *)(result + 4) = *(_DWORD *)(result + 4) & 0xFFFF1FFF | ((a2 - 1) << 13);
  return result;
}

