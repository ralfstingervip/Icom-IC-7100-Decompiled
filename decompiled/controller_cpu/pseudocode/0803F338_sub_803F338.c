// Function: sub_803F338 @ 0x0803F338
int __fastcall sub_803F338(int result, int a2, int a3)
{
  const char *v4; // r0
  unsigned __int8 v5; // r0
  char v6; // r0
  unsigned __int8 v7; // [sp+0h] [bp-18h] BYREF
  char v8; // [sp+1h] [bp-17h]
  char v9; // [sp+2h] [bp-16h]
  char v10; // [sp+3h] [bp-15h]
  unsigned __int8 v11[4]; // [sp+4h] [bp-14h] BYREF
  const char *v12; // [sp+8h] [bp-10h]
  char v13; // [sp+Ch] [bp-Ch]
  char v14; // [sp+Dh] [bp-Bh]
  char v15; // [sp+Eh] [bp-Ah]

  if ( a3 )
  {
    v7 = 5;
    v8 = 20;
    v9 = 92;
    v10 = 12;
    v14 = 0;
    v15 = 0;
    v11[0] = result;
    if ( result == 3 )
    {
      v13 = 12;
      v4 = "GPS MESSAGE:";
    }
    else
    {
      v13 = 14;
      v4 = (const char *)&unk_803F3FC;
    }
    v12 = v4;
    sub_803A5D4(&v7, v11, 0);
    v7 = 15;
    v8 = 36;
    v9 = -112;
    v10 = 12;
    v14 = 0;
    v15 = 0;
    if ( byte_2000104D < 0 )
      v5 = 6;
    else
      v5 = 3;
    v11[0] = v5;
    sub_802FD28(a3 + 9, 43);
    v13 = v6;
    v12 = (const char *)(a3 + 9);
    return sub_803A76A((char *)&v7, v11, 4, 3);
  }
  return result;
}

