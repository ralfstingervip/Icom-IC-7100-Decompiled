// Function: sub_8033536 @ 0x08033536
__int64 __fastcall sub_8033536(int a1, int a2, __int64 a3)
{
  _DWORD *v5; // r9
  int v6; // r1
  _DWORD *v7; // r4
  void (__fastcall *v8)(_DWORD); // r10
  int v9; // r0
  __int64 v11; // [sp+0h] [bp-28h] BYREF

  v11 = a3;
  v5 = (_DWORD *)a3;
  byte_20013464[0] = *(_BYTE *)(a2 + 4);
  v6 = *(unsigned __int8 *)(a2 + 4);
  if ( v6 )
    *((_BYTE *)*(&off_8066F70 + v6) + 5) = 0;
  if ( (byte_8066F14[a1] & 0xF0) == 0x40 )
  {
    if ( *(_BYTE *)(a2 + 8) )
    {
      sub_8033266(a1);
    }
    else if ( (*(_BYTE *)(a2 + 6) & 0x40) == 0 )
    {
LABEL_8:
      sub_8033356(a2, a1);
      return v11;
    }
    *(_DWORD *)(*(_DWORD *)(a2 + 12) + 40) = -50;
    goto LABEL_8;
  }
  v7 = (_DWORD *)dword_8066F60[a1];
  if ( (*(_BYTE *)(a2 + 6) & 1) != 0 )
  {
    v8 = (void (__fastcall *)(_DWORD))v7[1];
    sub_803340E(0);
    v8(*v7);
    sub_80333F0();
  }
  LODWORD(v11) = *v5;
  HIDWORD(v11) = *(_DWORD *)a2;
  if ( (v11 & 1) != ((*(unsigned __int8 *)(a2 + 6) >> 3) & 1) )
    LODWORD(v11) = v11 + 1;
  v9 = *(_BYTE *)(a2 + 6) & 1;
  *(_BYTE *)(a2 + 6) = v9;
  if ( (byte_8066F14[a1] & 4) != 0 || v9 == 1 )
    sub_8033490(a1, a2, (int *)&v11, v7[2]);
  return v11;
}

