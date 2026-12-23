// Function: sub_8066D40 @ 0x08066D40
void __fastcall sub_8066D40(int a1, int a2, int a3, unsigned int a4)
{
  const char *v4; // r0
  bool v5; // zf
  unsigned __int8 v6; // [sp+8h] [bp-30h] BYREF
  char v7; // [sp+9h] [bp-2Fh]
  char v8; // [sp+Ah] [bp-2Eh]
  char v9; // [sp+Bh] [bp-2Dh]
  int v10; // [sp+Ch] [bp-2Ch] BYREF
  const char *v11; // [sp+10h] [bp-28h]
  int v12; // [sp+14h] [bp-24h]
  int v13; // [sp+18h] [bp-20h] BYREF
  void *v14; // [sp+1Ch] [bp-1Ch]
  int v15; // [sp+20h] [bp-18h]
  int v16; // [sp+24h] [bp-14h] BYREF
  void *v17; // [sp+28h] [bp-10h]
  int v18; // [sp+2Ch] [bp-Ch]

  v6 = 2;
  v7 = 91;
  v8 = -59;
  v9 = 20;
  sub_803AC5C(&v6, 2u, 1, a4);
  v6 = 7;
  v7 = 92;
  v8 = -70;
  v9 = 0;
  v10 = 4;
  v11 = 0;
  v12 = 0;
  v16 = 0;
  v17 = 0;
  v18 = 0;
  v13 = 0;
  v14 = 0;
  v15 = 0;
  switch ( (unsigned __int8)byte_200013CC >> 5 )
  {
    case 0:
      LOBYTE(v12) = 4;
      v4 = (const char *)&unk_8066EE4;
      goto LABEL_9;
    case 1:
      LOBYTE(v12) = 4;
      v4 = (const char *)&unk_8066EE8;
      goto LABEL_9;
    case 2:
      LOBYTE(v12) = 4;
      v4 = (const char *)&unk_8066EEC;
      goto LABEL_9;
    case 3:
      LOBYTE(v12) = 5;
      v11 = "MSG:";
      LOBYTE(v16) = 4;
      LOBYTE(v18) = byte_200013E1;
      v17 = &unk_200013CD;
      LOBYTE(v13) = 4;
      LOBYTE(v15) = 0;
      v14 = 0;
      break;
    case 4:
      LOBYTE(v12) = 5;
      v4 = "UR?:";
      goto LABEL_9;
    case 5:
      LOBYTE(v12) = 6;
      v4 = "RPT?:";
      goto LABEL_9;
    case 6:
      LOBYTE(v12) = 8;
      v4 = (const char *)&unk_8066F0C;
LABEL_9:
      v11 = v4;
      LOBYTE(v16) = 4;
      LOBYTE(v18) = byte_200013EF;
      v17 = &unk_200013E2;
      LOBYTE(v13) = sub_8066EC6();
      LOBYTE(v15) = byte_200013E1;
      v14 = &unk_200013CD;
      break;
    default:
      break;
  }
  v5 = v11 == 0;
  if ( v11 )
    v5 = v17 == 0;
  if ( !v5 )
  {
    sub_803A5D4(&v6, (unsigned __int8 *)&v10, 0);
    v6 = sub_802FD88((unsigned __int8)v10, (int)v11, (unsigned __int8)v12, 0, 0) + 7;
    v8 = -70 - sub_802FD88((unsigned __int8)v10, (int)v11, (unsigned __int8)v12, 0, 0);
    sub_803A6F0((int)&v6, (char *)&v16, (char *)&v13, 0, (unsigned __int8)byte_200013F0, (byte_200013CC & 0x10) == 0);
  }
}

