// Function: sub_805D6B8 @ 0x0805D6B8
unsigned __int8 *__fastcall sub_805D6B8(int a1, int a2, int a3, unsigned int a4)
{
  const char *v4; // r0
  const char *v5; // r0
  const char *v6; // r0
  const char *v7; // r0
  char *v8; // r0
  const char *v9; // r0
  const char *v10; // r0
  const char *v11; // r0
  const char *v12; // r0
  const char *v13; // r0
  unsigned __int8 v14; // r0
  const char *v15; // r0
  unsigned __int8 v16; // r0
  const char *v17; // r0
  const char *v18; // r0
  const char *v19; // r0
  const char *v20; // r0
  const char *v21; // r0
  const char *v22; // r0
  unsigned __int8 *result; // r0
  char v24; // r3
  unsigned int v25; // r1
  unsigned __int8 v26; // [sp+8h] [bp-20h] BYREF
  char v27; // [sp+9h] [bp-1Fh]
  char v28; // [sp+Ah] [bp-1Eh]
  char v29; // [sp+Bh] [bp-1Dh]
  unsigned __int8 v30[4]; // [sp+Ch] [bp-1Ch] BYREF
  char *v31; // [sp+10h] [bp-18h]
  char v32; // [sp+14h] [bp-14h]
  char v33; // [sp+15h] [bp-13h]
  char v34; // [sp+16h] [bp-12h]
  bool v35; // [sp+18h] [bp-10h] BYREF
  unsigned __int8 v36; // [sp+19h] [bp-Fh] BYREF
  unsigned __int8 v37; // [sp+1Ah] [bp-Eh] BYREF
  unsigned __int8 v38; // [sp+1Bh] [bp-Dh] BYREF

  v37 = 0;
  v36 = 0;
  v26 = 6;
  v27 = 3;
  v28 = -66;
  v29 = 122;
  sub_803AC5C(&v26, 2u, 1, a4);
  sub_802F0FA(0xAu, 7u, 113);
  sub_802EEAC(0xAu, 7u, 146);
  sub_802EEAC(0xAu, 0x77u, 146);
  sub_80403BE((unsigned __int8)byte_20001294, (unsigned __int8)byte_20001293);
  sub_80404A6(0, (char *)&v38, &v35);
  v34 = 0;
  if ( !byte_20001295 )
  {
    v30[0] = 7;
    v33 = 2;
    v32 = 7;
    if ( v35 )
      v4 = (const char *)&unk_805E17C;
    else
      v4 = "FREQ  :";
    v31 = (char *)v4;
    v26 = 13;
    v27 = 12;
    v28 = 42;
    v29 = 12;
    sub_803A5D4(&v26, v30, 0);
    v26 = 59;
    v27 = 12;
    v28 = 90;
    v29 = 12;
    v33 = 0;
    v32 = 10;
    v31 = (char *)&unk_20001297;
    sub_803A5D4(&v26, v30, 0);
    v33 = 2;
    v32 = 7;
    if ( v35 )
      v5 = (const char *)&unk_805E18C;
    else
      v5 = "MODE  :";
    v31 = (char *)v5;
    v26 = 13;
    v27 = 28;
    v28 = 42;
    v29 = 12;
    sub_803A5D4(&v26, v30, 0);
    v26 = 59;
    v27 = 28;
    v28 = 90;
    v29 = 12;
    v33 = 0;
    v32 = 9;
    v31 = (char *)&unk_200012A1;
    sub_803A5D4(&v26, v30, 0);
    v33 = 2;
    if ( v35 )
    {
      v32 = 7;
      if ( byte_20001296 )
        v6 = (const char *)&unk_805E19C;
      else
        v6 = (const char *)&unk_805E1A4;
    }
    else
    {
      v32 = 7;
      if ( byte_20001296 )
        v6 = "POWER :";
      else
        v6 = "S-MET :";
    }
    v31 = (char *)v6;
    v26 = 13;
    v27 = 44;
    v28 = 42;
    v29 = 12;
    sub_803A5D4(&v26, v30, 0);
    v26 = 59;
    v27 = 44;
    v28 = 90;
    v29 = 12;
    v33 = 0;
    v32 = 5;
    v31 = (char *)&unk_200012AA;
    sub_803A5D4(&v26, v30, 0);
    v33 = 2;
    v32 = 7;
    if ( v35 )
      v7 = (const char *)&unk_805E1BC;
    else
      v7 = "START :";
    v31 = (char *)v7;
    v26 = 13;
    v27 = 60;
    v28 = 42;
    v29 = 12;
    sub_803A5D4(&v26, v30, 0);
    v26 = 59;
    v27 = 60;
    v28 = 90;
    v29 = 12;
    v33 = 0;
    v32 = 10;
    v31 = (char *)&unk_200012AF;
    sub_803A5D4(&v26, v30, 0);
    v26 = 59;
    v27 = 76;
    v28 = 90;
    v29 = 12;
    v33 = 0;
    v32 = 8;
    v8 = (char *)&unk_200012B9;
    goto LABEL_71;
  }
  if ( byte_20001295 != 2 )
  {
    if ( (unsigned __int8)byte_20001295 < 2u )
    {
      v30[0] = 7;
      v33 = 0;
      if ( v35 )
      {
        if ( byte_20001296 )
        {
          v32 = 10;
          v9 = (const char *)&unk_805E1CC;
        }
        else
        {
          v32 = 8;
          v9 = (const char *)&unk_805E1D8;
        }
      }
      else
      {
        v32 = 11;
        if ( byte_20001296 )
          v9 = "RX POSITION";
        else
          v9 = "MY POSITION";
      }
      v31 = (char *)v9;
      v26 = 13;
      v27 = 12;
      v28 = 48;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v33 = 2;
      if ( v35 )
      {
        v32 = 5;
        v10 = (const char *)&unk_805E1FC;
      }
      else
      {
        v32 = 4;
        v10 = "LAT:";
      }
      v31 = (char *)v10;
      v26 = 25;
      v27 = 28;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 65;
      v27 = 28;
      v28 = 84;
      v29 = 12;
      v33 = 0;
      v32 = 10;
      v31 = (char *)&unk_20001297;
      sub_803A5D4(&v26, v30, 0);
      v33 = 2;
      if ( v35 )
      {
        v32 = 5;
        v11 = (const char *)&unk_805E20C;
      }
      else
      {
        v32 = 4;
        v11 = "LON:";
      }
      v31 = (char *)v11;
      v26 = 25;
      v27 = 44;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 59;
      v27 = 44;
      v28 = 90;
      v29 = 12;
      v33 = 0;
      v32 = 11;
      v31 = (char *)&unk_200012A1;
      sub_803A5D4(&v26, v30, 0);
      v26 = 25;
      v27 = 60;
      v28 = 30;
      v29 = 12;
      v33 = 2;
      v32 = 3;
      v31 = (char *)&loc_805DBC8;
      sub_803A5D4(&v26, v30, 0);
      v26 = 59;
      v27 = 60;
      v28 = 90;
      v29 = 12;
      v33 = 0;
      v32 = 6;
      v31 = (char *)&unk_200012AC;
      sub_803A5D4(&v26, v30, 0);
      v33 = 2;
      if ( v35 )
      {
        v32 = 5;
        v12 = (const char *)&unk_805E21C;
      }
      else
      {
        v32 = 4;
        v12 = "ALT:";
      }
      v31 = (char *)v12;
      v26 = 25;
      v27 = 76;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 59;
      v27 = 76;
      v28 = 90;
      v29 = 12;
      v33 = 0;
      v32 = 8;
      v8 = (char *)&unk_200012B2;
    }
    else if ( byte_20001295 == 3 )
    {
      v30[0] = 7;
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v17 = (const char *)&unk_805E244;
      else
        v17 = "NAME:";
      v31 = (char *)v17;
      v26 = 13;
      v27 = 12;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 12;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 19;
      v31 = &byte_20001296;
      sub_803E4F4(12, 0, v30, 0x66u, &v37, (char *)&v36);
      sub_803A65E(&v26, v30, 0, v37, v36);
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v18 = (const char *)&unk_805E254;
      else
        v18 = "SIZE:";
      v31 = (char *)v18;
      v26 = 13;
      v27 = 28;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 28;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 6;
      v31 = (char *)&unk_200012A9;
      sub_803A5D4(&v26, v30, 0);
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v19 = (const char *)&unk_805E264;
      else
        v19 = "DATE:";
      v31 = (char *)v19;
      v26 = 13;
      v27 = 44;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 44;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 10;
      v31 = (char *)&unk_200012AF;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 60;
      v28 = 48;
      v29 = 12;
      v33 = 0;
      v32 = 8;
      v8 = (char *)&unk_200012B9;
    }
    else
    {
      v30[0] = 7;
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v20 = (const char *)&unk_805E244;
      else
        v20 = "NAME:";
      v31 = (char *)v20;
      v26 = 13;
      v27 = 12;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 12;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 19;
      v31 = &byte_20001296;
      sub_803E4F4(12, 0, v30, 0x66u, &v37, (char *)&v36);
      sub_803A65E(&v26, v30, 0, v37, v36);
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v21 = (const char *)&unk_805E274;
      else
        v21 = "FILE:";
      v31 = (char *)v21;
      v26 = 13;
      v27 = 28;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 28;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 12;
      v31 = (char *)&unk_200012A9;
      sub_803A5D4(&v26, v30, 0);
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v22 = (const char *)&unk_805E264;
      else
        v22 = "DATE:";
      v31 = (char *)v22;
      v26 = 13;
      v27 = 44;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 44;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 10;
      v31 = (char *)&unk_200012B5;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 60;
      v28 = 48;
      v29 = 12;
      v33 = 0;
      v32 = 8;
      v8 = &byte_200012BF;
    }
LABEL_71:
    v31 = v8;
    sub_803A5D4(&v26, v30, 0);
    goto LABEL_72;
  }
  v30[0] = 7;
  v33 = 0;
  if ( byte_20001296 )
  {
    v32 = 3;
    v13 = (const char *)&loc_805DBCC;
  }
  else
  {
    v32 = 7;
    v13 = "CALLER:";
  }
  v31 = (char *)v13;
  v26 = 13;
  v27 = 12;
  v28 = 42;
  v29 = 12;
  sub_803A5D4(&v26, v30, 0);
  v26 = 25;
  v27 = 28;
  v28 = 88;
  v29 = 12;
  v30[0] = 3;
  v33 = 0;
  v32 = 13;
  v31 = (char *)&unk_200012AA;
  sub_803A5D4(&v26, v30, 0);
  v14 = v38;
  if ( v38 != 3 )
    v14 = 7;
  v30[0] = v14;
  v26 = 25;
  v27 = 44;
  v28 = 126;
  v29 = 12;
  v33 = 0;
  v32 = 18;
  v31 = &byte_20001298;
  sub_803E4F4(12, 0, v30, 0x7Eu, &v37, (char *)&v36);
  sub_803A65E(&v26, v30, 0, v37, v36);
  v30[0] = 7;
  v33 = 0;
  if ( byte_20001296 )
  {
    v32 = 5;
    v15 = "FROM:";
  }
  else
  {
    v32 = 6;
    v15 = "RXRPT:";
  }
  v31 = (char *)v15;
  v26 = 13;
  v27 = 60;
  v28 = 36;
  v29 = 12;
  sub_803A5D4(&v26, v30, 0);
  v26 = 25;
  v27 = 76;
  v28 = 88;
  v29 = 12;
  v30[0] = 3;
  v33 = 0;
  v32 = 13;
  v31 = (char *)&unk_200012CA;
  sub_803A5D4(&v26, v30, 0);
  v16 = v38;
  if ( v38 != 3 )
    v16 = 7;
  v30[0] = v16;
  v26 = 25;
  v27 = 92;
  v28 = 126;
  v29 = 12;
  v33 = 0;
  v32 = 18;
  v31 = (char *)&unk_200012B8;
  sub_803E4F4(13, 0, v30, 0x7Eu, &v37, (char *)&v36);
  sub_803A65E(&v26, v30, 0, v37, v36);
LABEL_72:
  result = (unsigned __int8 *)(unsigned __int8)byte_200012D7;
  switch ( byte_200012D7 )
  {
    case 'f':
      sub_802FBE8(0xA4u, 9u, 25, 35, 1);
      v24 = 39;
      v25 = 7;
      break;
    case 'g':
      sub_802FBE8(0xA4u, 0x35u, 25, 35, 1);
      v24 = 39;
      v25 = 51;
      break;
    case 'h':
      sub_802FBE8(0xA4u, 0x63u, 25, 19, 1);
      v24 = 23;
      v25 = 97;
      break;
    default:
      return result;
  }
  return sub_802F002(0xA2u, v25, 29, v24);
}

