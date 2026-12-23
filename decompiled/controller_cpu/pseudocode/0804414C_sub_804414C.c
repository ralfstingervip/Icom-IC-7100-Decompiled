// Function: sub_804414C @ 0x0804414C
void __fastcall sub_804414C(int a1, _BYTE *a2, int a3, int a4, _BYTE *a5, char *a6)
{
  int v8; // r6
  unsigned __int8 *v9; // r4
  unsigned __int8 *v10; // r0
  int v11; // r0
  int v12; // r1
  unsigned __int8 *v13; // r11
  int v14; // r1
  int v15; // r2
  unsigned __int16 v16; // r0
  int v17; // r1
  unsigned __int8 *v18; // r0
  int v19; // r0
  int v20; // r1
  int v21; // r2
  int v22; // r1
  int v23; // r0
  bool v24; // [sp+8h] [bp-30h] BYREF
  _BYTE *v25; // [sp+Ch] [bp-2Ch]
  int v26; // [sp+10h] [bp-28h]

  v25 = a2;
  v26 = a3;
  v8 = 0;
  sub_80404A6(byte_20001F04, 0, &v24);
  v9 = (unsigned __int8 *)(a1 + 25 * (unsigned __int8)v26);
  if ( (unsigned __int16)(v9[10] + (v9[11] << 8)) < 0x104u )
  {
    if ( byte_20001F04[0] != 7 )
      goto LABEL_8;
    v10 = &byte_80559A4[0x2000 * v9[11] + 32 * v9[10]];
  }
  else
  {
    if ( byte_20001F04[0] != 7 )
      goto LABEL_8;
    v10 = (unsigned __int8 *)&unk_8057A04;
  }
  if ( v10[7] )
    byte_20001F04[0] = 6;
LABEL_8:
  byte_20001F78 = *v25 + 5;
  byte_20001F79 = v25[1] + 2;
  byte_20001F7A = -100;
  byte_20001F7B = 0;
  byte_20001F0D = 0;
  v11 = v9[10];
  v12 = v9[11];
  if ( (unsigned __int16)(v11 + ((_WORD)v12 << 8)) < 0x104u )
  {
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000 * v12
                                                                                  + 16
                                                                                  + 32 * v11
                                                                                  + 8 * a4]);
    v13 = *(unsigned __int8 **)&byte_80559A4[0x2000 * v9[11] + 16 + 32 * v9[10] + 8 * a4];
  }
  else
  {
    v13 = *(unsigned __int8 **)&byte_80559A4[8 * a4 + 8304];
    byte_20001F0C = (unsigned __int8)sub_803071C(v13);
  }
  dword_20001F08 = (int)v13;
  sub_803E4F4(0, (unsigned __int8)v26, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  v14 = v9[10];
  v15 = v9[11];
  v16 = v14 + ((_WORD)v15 << 8);
  if ( a4 )
  {
    if ( v16 < 0x104u )
      v17 = 32 * (v14 + (v15 << 8));
    else
      v17 = 8288;
    v8 = (unsigned __int8)(byte_80559A4[v17] + 1);
  }
  if ( v16 < 0x104u )
  {
    if ( byte_20001F04[0] != 7 )
      goto LABEL_23;
    v18 = &byte_80559A4[0x2000 * v9[11] + 32 * v9[10]];
  }
  else
  {
    if ( byte_20001F04[0] != 7 )
      goto LABEL_23;
    v18 = (unsigned __int8 *)&unk_8057A04;
  }
  if ( v18[8] )
    byte_20001F04[0] = 6;
LABEL_23:
  if ( v9[12] != 255 )
  {
    byte_20001F78 = *v25 + 5;
    byte_20001F79 = v25[1] + 16;
    byte_20001F7A = -100;
    byte_20001F7B = 0;
    byte_20001F0D = 2;
    v19 = v8 + v9[12];
    v20 = v9[10];
    v21 = v9[11];
    if ( (unsigned __int16)(v20 + ((_WORD)v21 << 8)) < 0x104u )
    {
      dword_20001F08 = *(_DWORD *)(*(_DWORD *)&byte_80559A4[0x2000 * v21 + 28 + 32 * v20] + 4 * v19);
      v23 = v8 + v9[12];
      v22 = *(_DWORD *)&byte_80559A4[0x2000 * v9[11] + 28 + 32 * v9[10]];
    }
    else
    {
      v22 = 0;
      dword_20001F08 = *(_DWORD *)(4 * v19);
      v23 = v8 + v9[12];
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v22 + 4 * v23));
    sub_803E4F4(4, (unsigned __int8)v26, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
    sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  }
  JUMPOUT(0x8042058);
}

