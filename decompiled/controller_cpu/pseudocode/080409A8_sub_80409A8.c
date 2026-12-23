// Function: sub_80409A8 @ 0x080409A8
int __fastcall sub_80409A8(unsigned int a1, int *a2)
{
  int v4; // r8
  int v5; // r5
  int v6; // r0
  int v7; // r1
  int v8; // r0
  unsigned int v9; // r0
  unsigned int v10; // r2
  int v11; // r0
  _DWORD v13[16]; // [sp+0h] [bp-40h] BYREF

  ((void (__fastcall *)(_DWORD *, void *, int))loc_80306A8)(v13, &unk_8040A84, 36);
  v4 = sub_8033318(a1);
  if ( !HIBYTE(word_20013444) )
  {
    if ( v4 < 0 )
      return v4;
    v5 = (int)*(&off_8066F70 + v4);
    sub_80333F0();
    if ( v4 == (unsigned __int16)word_2001344A )
    {
      *a2 = 1;
LABEL_21:
      a2[1] = *(unsigned __int8 *)(v5 + 9);
      a2[2] = *(unsigned __int8 *)(v5 + 9);
      a2[6] = *(unsigned __int8 *)(v5 + 11);
      a2[7] = *(unsigned __int8 *)(v5 + 10);
      a2[8] = 0;
      return sub_803340E(0);
    }
    if ( (*(_BYTE *)(v5 + 6) & 0x20) != 0 )
    {
      *a2 = 4;
    }
    else
    {
      v6 = *(_BYTE *)(v5 + 6) & 0x16;
      *a2 = v6;
      if ( v6 != 4 )
        goto LABEL_21;
    }
    v7 = *(unsigned __int8 *)(v5 + 8);
    if ( *(_BYTE *)(v5 + 8) )
    {
      v8 = v13[((int)(unsigned __int8)byte_8066F14[*(unsigned __int8 *)(v5 + 8)] >> 4) - 2];
      if ( v8 == 16 )
        --v7;
    }
    else if ( (*(_BYTE *)(v5 + 6) & 0x40) != 0 )
    {
      v8 = 1;
    }
    else
    {
      v8 = 2;
    }
    a2[3] = v8;
    a2[4] = v7;
    if ( (*(_BYTE *)(v5 + 6) & 0x80) != 0 )
    {
      v9 = *(_DWORD *)v5 - HIDWORD(qword_2001344C);
      v10 = 2 * (v9 / 2);
      if ( v9 != v10 )
      {
        a2[5] = v10;
        goto LABEL_21;
      }
      v11 = v10 - 2;
    }
    else
    {
      v11 = -1;
    }
    a2[5] = v11;
    goto LABEL_21;
  }
  return -25;
}

