// Function: sub_80432BE @ 0x080432BE
void __fastcall sub_80432BE(int a1, _BYTE *a2, int a3, int a4)
{
  int v4; // r7
  char *v5; // r11
  int v6; // r1
  _BYTE *v7; // r2
  int v8; // r3
  char *v9; // r12
  int v10; // lr
  char *v11; // r12
  int v12; // lr
  _BYTE *v13; // r11
  int v14; // r8
  unsigned __int8 v15; // r6
  int v16; // r10
  unsigned __int8 v17; // r0
  int v18; // r7
  unsigned __int8 v19; // r0
  unsigned __int8 v20[8]; // [sp+8h] [bp-30h] BYREF
  _BYTE *v21; // [sp+10h] [bp-28h]

  v21 = a2;
  v4 = 78 * a3;
  v5 = (char *)&dword_20001044 + 78 * a3;
  if ( v5[277] )
  {
    byte_20001F78 = *a2 + 2;
    byte_20001F79 = v21[1] + 3;
    byte_20001F7A = 0;
    byte_20001F7B = 0;
    dword_20001F7C = (int)&unk_804C25C;
    sub_803A74A((unsigned __int8 *)&byte_20001F78, &dword_20001F7C, 1, a4);
  }
  byte_20001F78 = *v21 + 10;
  byte_20001F79 = v21[1] + 2;
  byte_20001F7A = 12;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 3;
  dword_20001F08 = (int)(v5 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  v6 = 0;
  *(_WORD *)v20 = 0;
  v7 = (char *)&dword_20001044 + v4 + 278;
  v8 = 70;
  do
  {
    if ( *((_BYTE *)&dword_20001044 + v4 + v6 + 278) == 42 )
    {
      if ( v5[348] == 32 )
      {
        v9 = v5 + 1;
        v10 = 3;
        do
        {
          byte_20001B6C[v6] = v9[348];
          byte_20001B6C[v6 + 74] = 1;
          v6 = (unsigned __int8)(v6 + 1);
          ++v9;
          --v10;
        }
        while ( v10 );
      }
      else
      {
        v11 = v5;
        v12 = 4;
        do
        {
          byte_20001B6C[v6] = v11[348];
          byte_20001B6C[v6 + 74] = 1;
          v6 = (unsigned __int8)(v6 + 1);
          ++v11;
          --v12;
        }
        while ( v12 );
      }
    }
    else
    {
      byte_20001B6C[v6] = *v7;
      byte_20001B6C[v6 + 74] = 0;
      v6 = (unsigned __int8)(v6 + 1);
    }
    ++v7;
    --v8;
  }
  while ( v8 );
  byte_20001F78 = *v21 + 30;
  byte_20001F79 = v21[1] + 2;
  byte_20001F7A = -124;
  byte_20001F7B = 12;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  v13 = byte_20001B6C;
  v14 = 0;
  v15 = 74;
  v16 = 2;
  while ( 1 )
  {
    sub_802FD88((unsigned __int8)byte_20001F04[0], (int)v13, 74, (unsigned __int8)byte_20001F7A, (int)v20);
    v17 = v20[0];
    if ( v15 <= (unsigned int)v20[0] )
      v17 = v15;
    v20[0] = v17;
    v18 = 0;
    if ( v17 )
    {
      do
      {
        v20[1] = v13[v18];
        v19 = sub_802FD88((unsigned __int8)byte_20001F04[0], (int)&v20[1], 1, 0, 0);
        if ( byte_20001B6C[v14 + 74 + v18] )
        {
          sub_802FBE8(
            (unsigned __int8)byte_20001F78,
            (unsigned __int8)byte_20001F79,
            v19,
            (unsigned __int8)byte_20001F7B,
            1);
          sub_8004BA0((unsigned __int8)byte_20001F04[0], (char *)&v20[1], 1, &byte_20001F78, byte_20001F79, 1);
        }
        else
        {
          sub_8004BA0(
            (unsigned __int8)byte_20001F04[0],
            (char *)&v20[1],
            1,
            &byte_20001F78,
            byte_20001F79,
            byte_20001B6C[v14 + 74 + v18]);
        }
        v18 = (unsigned __int8)(v18 + 1);
      }
      while ( v18 < v20[0] );
    }
    byte_20001F78 = *v21 + 30;
    byte_20001F79 += byte_20001F7B + 1;
    v13 += v20[0];
    v14 = (unsigned __int8)(v14 + v20[0]);
    v15 -= v20[0];
    if ( !--v16 )
      JUMPOUT(0x8042058);
  }
}

