// Function: sub_8031BA6 @ 0x08031BA6
__int64 sub_8031BA6()
{
  __int64 v0; // r0
  int v1; // r2
  int v2; // r3
  int v3; // r0
  char v4; // r0
  char v5; // r0
  int v7; // [sp+0h] [bp-18h] BYREF
  int v8; // [sp+4h] [bp-14h] BYREF
  char *v9; // [sp+8h] [bp-10h] BYREF
  char v10; // [sp+Ch] [bp-Ch]
  char v11; // [sp+Dh] [bp-Bh]
  char v12; // [sp+Eh] [bp-Ah]

  sub_803310C(byte_20000008, 3200);
  if ( byte_20001E24 == 4 )
  {
    LOBYTE(v9) = 25;
    sub_8004BA0(3, "Touch Screen Calibration", 24, &v9, 0x3Cu, 0);
    switch ( byte_20001FBD )
    {
      case 1:
        LODWORD(v0) = sub_802FBE8(0xBBu, 0xAu, 3, 3, 0);
        return sub_80313FC(v0, SHIDWORD(v0), v1, v2);
      case 0:
        goto LABEL_10;
      case 3:
        LODWORD(v0) = sub_802FBE8(0xBBu, 0x73u, 3, 3, 0);
        return sub_80313FC(v0, SHIDWORD(v0), v1, v2);
    }
    if ( (unsigned __int8)byte_20001FBD >= 3u )
    {
LABEL_10:
      LODWORD(v0) = sub_802FBE8(0xAu, 0xAu, 3, 3, 0);
      return sub_80313FC(v0, SHIDWORD(v0), v1, v2);
    }
    LODWORD(v0) = sub_802FBE8(0xAu, 0x73u, 3, 3, 0);
  }
  else if ( (unsigned __int8)byte_20001E24 < 5u )
  {
    LODWORD(v0) = (unsigned __int8)byte_2000104B;
    if ( byte_2000104B == 2 )
    {
      v3 = ((int (*)(void))loc_80397F8)();
      ((void (__fastcall *)(int))loc_8039818)(v3);
      v7 = 213935876;
      v12 = 0;
      v11 = 0;
      LOBYTE(v8) = 7;
      sub_802FD28((int)&byte_2000104D, 33);
      v10 = v4;
      v9 = &byte_2000104D;
      sub_803A5D4(&v7, &v8, 0);
      v7 = 213939204;
      v12 = 0;
      v11 = 0;
      LOBYTE(v8) = 7;
      sub_802FD28((int)&byte_2000106E, 33);
      v10 = v5;
      v9 = &byte_2000106E;
      LODWORD(v0) = sub_803A5D4(&v7, &v8, 0);
    }
    else if ( byte_2000104B == 1 )
    {
      v0 = sub_804054E();
    }
  }
  else
  {
    LODWORD(v0) = sub_8031CEE((unsigned __int8)byte_20001FBA);
  }
  return sub_80313FC(v0, SHIDWORD(v0), v1, v2);
}

