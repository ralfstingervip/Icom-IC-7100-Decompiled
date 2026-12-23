// Function: sub_8040BB4 @ 0x08040BB4
int *__fastcall sub_8040BB4(int a1, int a2, int a3)
{
  *(_DWORD *)(a2 + 12) = *(_DWORD *)(a3 + 8) + *(_DWORD *)(a3 + 12);
  *(_BYTE *)(a2 + 9) = *(_BYTE *)(a3 + 20);
  *(_BYTE *)(a2 + 10) = 0;
  *(_BYTE *)(a2 + 7) = 3;
  return sub_8033356(a2, a1);
}

