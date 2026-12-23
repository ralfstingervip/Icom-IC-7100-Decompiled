// Function: sub_8040B4C @ 0x08040B4C
int __fastcall sub_8040B4C(int a1, int a2, unsigned __int8 a3)
{
  return sub_8040B54(a1, a2, (unsigned __int16)(a3 | (a3 << 8)) | ((unsigned __int16)(a3 | (a3 << 8)) << 16));
}

