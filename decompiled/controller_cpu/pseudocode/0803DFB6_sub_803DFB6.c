// Function: sub_803DFB6 @ 0x0803DFB6
unsigned int __fastcall sub_803DFB6(int a1, int a2, int a3, int a4)
{
  char v4; // r4
  _DWORD *v5; // r8
  int v6; // r6
  unsigned int v7; // r0
  char v8; // r0
  int v9; // r5
  int v10; // r0
  int v11; // r0
  unsigned int result; // r0
  unsigned __int8 v13; // [sp+4h] [bp-14h] BYREF
  _BYTE v14[3]; // [sp+5h] [bp-13h] BYREF
  unsigned __int8 v15; // [sp+8h] [bp-10h] BYREF
  char v16; // [sp+9h] [bp-Fh]
  unsigned __int8 v17; // [sp+Ah] [bp-Eh]
  char v18; // [sp+Bh] [bp-Dh]
  unsigned __int8 v19[4]; // [sp+Ch] [bp-Ch] BYREF
  _BYTE *v20; // [sp+10h] [bp-8h]
  unsigned __int8 v21; // [sp+14h] [bp-4h]
  char v22; // [sp+15h] [bp-3h]
  char v23; // [sp+16h] [bp-2h]
  _BYTE v24[8]; // [sp+18h] [bp+0h] BYREF

  v13 = 0;
  v23 = 0;
  v22 = 0;
  v4 = 7;
  v5 = &dword_20001044;
  v6 = 4;
  do
  {
    v15 = 10;
    v17 = -110;
    v18 = 29;
    v16 = v4;
    sub_803A48C(&v15, 38, a3, a4);
    v15 = 15;
    v16 += 9;
    v17 = 18;
    v18 = 0;
    v19[0] = 7;
    v21 = 3;
    v7 = *((unsigned __int8 *)v5 + 594);
    if ( v7 >= 0x10 )
    {
      v9 = (int)v5 + 595;
      if ( v7 == 16 )
      {
        v15 = 15;
        v17 = -118;
        v18 = 0;
        sub_80404A6(v19, 0, v14);
        v20 = (char *)v5 + 595;
        sub_802FD28((int)v5 + 595, 24);
        sub_802FD88(v19[0], (int)v20, v10, v17, (int)&v13);
        goto LABEL_15;
      }
      v15 = 35;
      v17 = 119;
      v18 = 0;
      v19[0] = 3;
    }
    else
    {
      v24[0] = 100;
      if ( v7 >= 0xA )
      {
        if ( v7 - 10 >= 4 )
        {
          if ( v7 == 14 )
            v8 = 42;
          else
            v8 = 35;
        }
        else
        {
          v8 = v7 + 55;
        }
      }
      else
      {
        v8 = v7 + 48;
      }
      v24[1] = v8;
      v24[2] = 58;
      v20 = v24;
      sub_8030046(v24, v21);
      sub_803A5D4(&v15, v19, 0);
      v15 = 35;
      v17 = 119;
      v18 = 0;
      v19[0] = 3;
      v9 = (int)v5 + 595;
    }
    v20 = (_BYTE *)v9;
    sub_802FD28(v9, 24);
    sub_802FD88(v19[0], (int)v20, v11, v17, (int)&v13);
LABEL_15:
    v21 = v13;
    result = sub_803A5D4(&v15, v19, 0);
    v5 = (_DWORD *)((char *)v5 + 50);
    v4 += 28;
    --v6;
  }
  while ( v6 );
  return result;
}

