// Function: sub_803E128 @ 0x0803E128
unsigned int sub_803E128()
{
  char v0; // r6
  char v1; // r7
  int v2; // r3
  int v3; // r2
  int v4; // r3
  char v5; // r1
  int v6; // r4
  char v7; // r0
  int v8; // r0
  int v10; // [sp+4h] [bp-24h] BYREF
  int v11[8]; // [sp+8h] [bp-20h] BYREF

  v0 = 3;
  v1 = 0;
  sub_803C078(0x29u, 0x5Au, (int)&unk_804C0E8, 0);
  if ( byte_200010F8 )
  {
    v10 = 31283;
    v11[0] = (int)&unk_804C100;
    sub_803A74A((unsigned __int8 *)&v10, v11, 0, v2);
  }
  if ( byte_200010F9 )
  {
    v10 = 31383;
    v11[0] = (int)&unk_804C108;
    sub_803A74A((unsigned __int8 *)&v10, v11, 0, v2);
  }
  sub_803C078(0x95u, 0x5Au, (int)&unk_804C0F0, 0);
  v10 = 0;
  switch ( byte_200010FA )
  {
    case 3:
      v1 = 59;
      v5 = 27;
LABEL_19:
      BYTE2(v10) = v5;
      break;
    case 5:
      v1 = 59;
      v5 = 15;
      goto LABEL_19;
    case 7:
      v1 = 62;
      v5 = 9;
      goto LABEL_19;
    case 9:
      v1 = 59;
      v5 = 7;
      goto LABEL_19;
    case 11:
      v1 = 60;
LABEL_18:
      v5 = 5;
      goto LABEL_19;
    case 13:
      v0 = 2;
      v1 = 58;
      goto LABEL_18;
  }
  v6 = 0;
  if ( byte_200010FA )
  {
    while ( 1 )
    {
      LOBYTE(v10) = v1 + v6 * (v0 + BYTE2(v10));
      v7 = *((_BYTE *)&dword_20001044 + v6 + 187);
      BYTE1(v10) = 120 - v7;
      HIBYTE(v10) = v7;
      sub_803A48C((unsigned __int8 *)&v10, 21, v3, v4);
      v8 = (unsigned __int8)byte_200010F7 - 1;
      if ( v6 != (unsigned __int8)byte_200010FA >> 1 )
        break;
      if ( v6 == v8 )
        goto LABEL_25;
      sub_802F0FA((unsigned __int8)(v10 + (BYTE2(v10) >> 1)), (unsigned __int8)(BYTE1(v10) + HIBYTE(v10) + 2), 3);
LABEL_27:
      v6 = (unsigned __int8)(v6 + 1);
      if ( v6 >= (unsigned __int8)byte_200010FA )
        return sub_802EEEC(0x39u, 0x6Eu, 91, 1u, 1);
    }
    if ( v6 != v8 )
    {
      sub_802EEAC((unsigned __int8)(v10 + (BYTE2(v10) >> 1)), (unsigned __int8)(BYTE1(v10) + HIBYTE(v10) + v0), 1);
      goto LABEL_27;
    }
LABEL_25:
    sub_8004596(
      (int)&unk_804C118,
      (unsigned __int8)(v10 + (BYTE2(v10) >> 1) - 2),
      (unsigned __int8)(BYTE1(v10) + HIBYTE(v10) + 2),
      0);
    goto LABEL_27;
  }
  return sub_802EEEC(0x39u, 0x6Eu, 91, 1u, 1);
}

