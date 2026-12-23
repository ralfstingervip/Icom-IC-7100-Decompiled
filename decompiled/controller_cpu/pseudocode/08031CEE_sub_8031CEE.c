// Function: sub_8031CEE @ 0x08031CEE
void __fastcall sub_8031CEE(int a1)
{
  unsigned int v2; // r0
  unsigned int j; // r5
  int v4; // r4
  unsigned __int8 *v5; // r6
  char v6; // r0
  char *v7; // r4
  unsigned __int8 *v8; // r5
  unsigned __int8 v9; // r0
  unsigned __int8 *v10; // r4
  unsigned __int8 v11; // r0
  unsigned __int8 i; // [sp+8h] [bp-18h] BYREF

  if ( (unsigned int)(a1 - 33) < 9 )
  {
    v2 = a1 - 32;
    switch ( a1 )
    {
      case '!':
        for ( i = 0; i < 0xC8u; i += 2 )
          sub_802F0FA(i, 0, 128);
        break;
      case ' ':
        goto LABEL_14;
      case '#':
        sub_802FBE8(0, 0, 200, 128, 0);
        break;
      default:
        if ( v2 >= 3 )
        {
LABEL_14:
          sub_8004596((int)&unk_8051E34, 0, 0, 0);
          sub_803005E(0x23u, 0x5Au, 130, 12);
          break;
        }
        for ( j = 0; j < 0x80; j += 2 )
          sub_802EEAC(0, j, 200);
        break;
    }
  }
  i = 20;
  v4 = 12 * a1;
  v5 = *(unsigned __int8 **)((char *)&unk_8031ED0 + v4);
  v6 = (unsigned __int8)sub_803071C(v5);
  sub_8004BA0(3, (char *)v5, v6, &i, 0x1Eu, 0);
  v7 = (char *)&unk_8031ED0 + v4;
  v8 = (unsigned __int8 *)*((_DWORD *)v7 + 1);
  v9 = (unsigned __int8)sub_803071C(v8);
  sub_802FCD8(3, (char *)v8, v9, 0x3Cu, 0, 0);
  v10 = (unsigned __int8 *)*((_DWORD *)v7 + 2);
  v11 = (unsigned __int8)sub_803071C(v10);
  sub_802FCD8(3, (char *)v10, v11, 0x5Au, 0, 0);
}

