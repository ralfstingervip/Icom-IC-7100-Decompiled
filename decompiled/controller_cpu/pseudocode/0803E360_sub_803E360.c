// Function: sub_803E360 @ 0x0803E360
unsigned int __fastcall sub_803E360(unsigned int result, int a2, int a3)
{
  unsigned __int8 *v3; // r4
  unsigned __int8 v4; // r0
  unsigned __int8 v5; // r0
  unsigned __int8 v6; // [sp+4h] [bp-1Ch] BYREF
  char v7; // [sp+5h] [bp-1Bh]
  char v8; // [sp+6h] [bp-1Ah]
  char v9; // [sp+7h] [bp-19h]
  unsigned __int8 v10[4]; // [sp+8h] [bp-18h] BYREF
  unsigned __int8 *v11; // [sp+Ch] [bp-14h]
  unsigned __int8 v12; // [sp+10h] [bp-10h]
  char v13; // [sp+11h] [bp-Fh]
  char v14; // [sp+12h] [bp-Eh]

  v3 = (unsigned __int8 *)result;
  if ( result )
  {
    if ( a2 == 7 )
    {
      if ( a3 == 1 )
        v4 = 6;
      else
        v4 = 7;
      v10[0] = v4;
    }
    else
    {
      v10[0] = a2;
    }
    v13 = 0;
    v14 = 0;
    v12 = (unsigned __int8)sub_803071C(v3);
    v11 = v3;
    v6 = 11;
    v7 = 1;
    v8 = sub_802FD88(v10[0], (int)v3, v12, 0, 0);
    v9 = 0;
    sub_803A5D4(&v6, v10, 1);
    if ( v10[0] == 6 )
      v5 = sub_8030528((int)&unk_2000104F, 20);
    else
      sub_802FD28((int)&unk_2000104F, 20);
    v12 = v5;
    v11 = (unsigned __int8 *)&unk_2000104F;
    v6 += v8;
    v7 = 1;
    v8 = sub_802FD88(v10[0], (int)&unk_2000104F, v5, 0, 0);
    v9 = 0;
    return sub_803A5D4(&v6, v10, 1);
  }
  return result;
}

