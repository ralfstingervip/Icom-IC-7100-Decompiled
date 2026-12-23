// Function: sub_802ED60 @ 0x0802ED60
unsigned int __fastcall sub_802ED60(int a1, signed __int8 a2, int a3)
{
  int v5; // r6
  int v6; // r7
  int v7; // r2
  const char *v8; // r1
  unsigned __int8 v9; // r0
  _DWORD v11[6]; // [sp+8h] [bp-30h] BYREF
  int v12; // [sp+20h] [bp-18h] BYREF

  v12 = a1;
  v5 = (unsigned __int8)byte_200010FF >> 3;
  v6 = (unsigned __int8)byte_200010FF >> 2;
  sub_8030648(v11, 20);
  switch ( v5 )
  {
    case 1:
      v11[0] = 4346700;
      if ( (v6 & 1) != 0 )
        goto LABEL_11;
      goto LABEL_19;
    case 2:
      v11[0] = 4346709;
      if ( (v6 & 1) != 0 )
        goto LABEL_11;
      goto LABEL_19;
    case 3:
      v7 = 3;
      v8 = (const char *)&unk_802EF68;
      goto LABEL_17;
    case 4:
      v7 = 5;
      v8 = "CW-R";
      goto LABEL_17;
    case 5:
      v7 = 5;
      v8 = "RTTY";
      goto LABEL_17;
    case 6:
      v7 = 7;
      v8 = "RTTY-R";
      goto LABEL_17;
    case 7:
      v8 = (const char *)&unk_802EF5C;
      if ( (v6 & 1) != 0 )
        goto LABEL_10;
      v7 = 3;
      goto LABEL_17;
    case 8:
      v8 = (const char *)&unk_802EF60;
      if ( (v6 & 1) != 0 )
      {
LABEL_10:
        ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v11, v8, 3);
LABEL_11:
        sub_80306FE(v11, &unk_802EF64);
      }
      else
      {
        v7 = 3;
LABEL_17:
        ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v11, v8, v7);
      }
LABEL_19:
      if ( a3 != 1 )
        return sub_8004BA0(2, (char *)v11, 20, &v12, a2, 1);
      v9 = sub_803071C(v11);
      return ((int (__fastcall *)(int, _DWORD *, _DWORD, _DWORD, _DWORD, int))sub_802FFD2)(
               2,
               v11,
               v9,
               (unsigned __int8)v12,
               a2,
               1);
    case 9:
      v11[0] = 5064279;
      goto LABEL_19;
    case 10:
      v7 = 3;
      v8 = (const char *)&unk_802EF50;
      goto LABEL_17;
    default:
      goto LABEL_19;
  }
}

