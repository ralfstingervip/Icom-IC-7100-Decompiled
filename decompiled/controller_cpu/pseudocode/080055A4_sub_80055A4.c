// Function: sub_80055A4 @ 0x080055A4
int __fastcall sub_80055A4(int result, unsigned int a2, unsigned int a3, _BYTE *a4)
{
  char *v4; // r1
  int v5; // r3
  int v6; // r4
  char *v7; // r1

  if ( a2 >= 0xC )
    a2 = 4;
  v4 = (char *)&unk_8005608 + 8 * a2;
  *a4 = v4[6];
  v5 = *(_DWORD *)v4;
  if ( !*(_DWORD *)v4 )
  {
    *(_BYTE *)result = 12;
    *(_BYTE *)(result + 1) = 2;
    if ( a3 < 0x1B29 )
      v7 = (char *)&unk_8005668 + 24 * a3;
    else
      v7 = 0;
    goto LABEL_12;
  }
  v6 = 0;
  if ( a3 >= *((unsigned __int16 *)v4 + 2) || !*(_DWORD *)(v5 + 8 * a3 + 4) )
  {
    a3 = 0;
    v6 = 1;
  }
  *(_QWORD *)result = *(_QWORD *)(v5 + 8 * a3);
  if ( v6 )
  {
    v7 = 0;
LABEL_12:
    *(_DWORD *)(result + 4) = v7;
  }
  return result;
}

