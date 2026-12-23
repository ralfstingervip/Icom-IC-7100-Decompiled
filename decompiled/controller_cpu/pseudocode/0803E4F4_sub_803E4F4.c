// Function: sub_803E4F4 @ 0x0803E4F4
void __fastcall sub_803E4F4(int a1, int a2, unsigned __int8 *a3, unsigned __int8 a4, _BYTE *a5, char *a6)
{
  int v8; // r7
  int v9; // r2
  unsigned __int8 v10; // r5
  unsigned int v11; // r0

  v8 = a2 + a1;
  v9 = (unsigned __int8)byte_20001E64[a2 + a1];
  v10 = a2 + a1;
  if ( v9 != byte_20001E78[a2 + a1] )
  {
    byte_20001E78[v8] = v9;
    byte_20001DDC[2 * v8] = -1;
    byte_20001DDC[2 * v8 + 1] = 0;
    sub_8005416(*a3, *((_DWORD *)a3 + 1), a3[8], a4, 0, v10, a5, a6);
    sub_804500C(v10, byte_20001DDC[2 * v8], 2);
  }
  v11 = sub_8045044(v10);
  sub_8005416(*a3, *((_DWORD *)a3 + 1), a3[8], a4, v11, v10, a5, a6);
}

