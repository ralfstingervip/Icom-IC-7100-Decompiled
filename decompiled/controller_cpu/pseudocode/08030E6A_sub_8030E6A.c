// Function: sub_8030E6A @ 0x08030E6A
int __fastcall sub_8030E6A(int a1)
{
  int v2; // r0
  int v3; // r0
  int v4; // r0
  int v5; // r0
  int v6; // r0
  int v7; // r0
  int v8; // r0
  unsigned __int16 *v9; // r1
  unsigned int v10; // r3
  bool v11; // cf
  unsigned int v12; // r2
  bool v13; // cf
  int v14; // r1
  int i; // r0
  int v16; // r6
  int v17; // r7
  int v18; // r8
  int v19; // r9
  int v20; // r10
  int v21; // r0
  unsigned __int16 v23; // [sp+0h] [bp-68h] BYREF
  unsigned __int16 v24; // [sp+2h] [bp-66h]
  unsigned __int16 v25; // [sp+4h] [bp-64h]
  unsigned __int16 v26; // [sp+6h] [bp-62h]
  unsigned __int16 v27; // [sp+8h] [bp-60h]
  unsigned __int16 v28; // [sp+Ah] [bp-5Eh]
  unsigned __int16 v29; // [sp+Ch] [bp-5Ch]
  unsigned __int16 v30; // [sp+Eh] [bp-5Ah]
  _DWORD v31[4]; // [sp+10h] [bp-58h] BYREF
  _DWORD v32[18]; // [sp+20h] [bp-48h] BYREF

  v32[0] = 268372736;
  v32[1] = 268372736;
  v32[2] = 83820544;
  v32[3] = 268372736;
  v32[4] = 268372736;
  v32[5] = 83820544;
  v32[6] = 83820544;
  v32[7] = 83820544;
  if ( !a1 )
  {
    sub_8031154(128);
    sub_80314EE(128);
  }
  byte_20001FBD = 0;
  byte_20001FB4 = 1;
  sub_8031584(10);
  while ( 1 )
  {
    while ( 1 )
    {
      sub_8032DC8(1);
      v8 = (unsigned __int8)byte_20001F94 << 31;
      if ( (byte_20001F94 & 1) != 0 )
      {
        v9 = (unsigned __int16 *)(unsigned __int8)byte_20001FBD;
        v8 = (int)&byte_20001F6C;
        v10 = LOWORD(v32[2 * (unsigned __int8)byte_20001FBD]);
        v11 = (unsigned __int16)word_20001F6E >= v10;
        if ( (unsigned __int16)word_20001F6E >= v10 )
        {
          v9 = (unsigned __int16 *)&v32[2 * (unsigned __int8)byte_20001FBD];
          v11 = v9[1] >= (unsigned int)(unsigned __int16)word_20001F6E;
        }
        if ( v11 )
        {
          v8 = (unsigned __int16)word_20001F70;
          v12 = v9[2];
          v13 = (unsigned __int16)word_20001F70 >= v12;
          if ( (unsigned __int16)word_20001F70 >= v12 )
            v13 = v9[3] >= (unsigned int)(unsigned __int16)word_20001F70;
          if ( v13 )
          {
            if ( !a1 )
              goto LABEL_19;
            break;
          }
        }
      }
      if ( !a1 )
        goto LABEL_7;
      if ( !byte_200017B4 )
        break;
      v2 = sub_80315E4(1);
      v3 = sub_8031B00(v2);
      v4 = sub_80323AC(v3);
      v5 = sub_8031DD8(v4);
      v6 = sub_8032526(v5);
      v7 = sub_803264A(v6);
      v8 = sub_8031182(v7);
LABEL_7:
      sub_8032960(v8);
    }
    if ( !byte_200017B4 )
      goto LABEL_24;
LABEL_19:
    v14 = (unsigned __int8)byte_20001FBD;
    *(&v23 + 2 * (unsigned __int8)byte_20001FBD) = word_20001F6E;
    *(&v23 + 2 * v14 + 1) = word_20001F70;
    byte_20001FBD = v14 + 1;
    if ( (unsigned __int8)(v14 + 1) == 4 )
      break;
    byte_20001FB4 = 1;
    sub_8031584(10);
    for ( i = (unsigned __int8)byte_20001F94 << 31; (byte_20001F94 & 1) != 0; i = (unsigned __int8)byte_20001F94 << 31 )
    {
      sub_8032960(i);
      sub_8032DC8(1);
    }
  }
  if ( !a1 )
    goto LABEL_25;
LABEL_24:
  if ( !byte_200017B4 )
    goto LABEL_26;
LABEL_25:
  word_20001F98 = v27;
  word_20001F9A = v23;
  word_20001F9C = v29;
  v16 = v25;
  word_20001F9E = v25;
  v17 = v30;
  word_20001FA4 = v30;
  v18 = v28;
  word_20001FA6 = v28;
  v19 = v26;
  word_20001FA0 = v26;
  v20 = v24;
  word_20001FA2 = v24;
  qmemcpy(v31, "SX3393 V0.50-000", sizeof(v31));
  sub_8032E48();
  sub_8032E74(&word_80BF800);
  sub_8032FE4(&word_80BF800, v23);
  sub_8032FE4(&word_80BF802, v20);
  sub_8032FE4(&word_80BF804, v16);
  sub_8032FE4(&word_80BF806, v19);
  sub_8032FE4(&word_80BF808, v27);
  sub_8032FE4(&word_80BF80A, v18);
  sub_8032FE4(&word_80BF80C, v29);
  sub_8032FE4(&word_80BF80E, v17);
  sub_8032EE8(&unk_80BF810, v31[0]);
  sub_8032EE8(&unk_80BF814, v31[1]);
  sub_8032EE8(&unk_80BF818, v31[2]);
  v21 = sub_8032EE8(&unk_80BF81C, v31[3]);
  sub_8032E5E(v21);
LABEL_26:
  byte_20001E24 = 0;
  byte_200017B4 = 0;
  byte_20001FB4 = 1;
  return sub_8031584(10);
}

