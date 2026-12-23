// Function: sub_80583D8 @ 0x080583D8
void sub_80583D8()
{
  int v0; // r5
  char v1; // r0
  char v2; // r0
  char v3; // r0
  char v4; // r0
  int v5; // r2
  int v6; // r3
  char v7; // r0
  const char *v8; // r0
  char v9[4]; // [sp+0h] [bp-20h] BYREF
  unsigned __int8 v10[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v11; // [sp+8h] [bp-18h]
  char v12; // [sp+Ch] [bp-14h]
  char v13; // [sp+Dh] [bp-13h]
  char v14; // [sp+Eh] [bp-12h]

  v0 = 0;
  v9[0] = 0;
  v9[1] = 88;
  v9[2] = -56;
  v9[3] = 8;
  v10[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v12 = v1;
  v11 = (char *)&unk_200010E2;
  v13 = 0;
  v14 = 0;
  sub_803A8E2((unsigned __int8 *)v9, v10, 1);
  strcpy(v9, "+a\"");
  v10[0] = 2;
  sub_802FD28((int)&byte_200010F6, 4);
  v12 = v2;
  v11 = &byte_200010F6;
  v13 = 1;
  v14 = 0;
  sub_803A5D4((unsigned __int8 *)v9, v10, 0);
  strcpy(v9, "Sa\"");
  v10[0] = 2;
  sub_802FD28((int)&byte_200010FA, 4);
  v12 = v3;
  v11 = &byte_200010FA;
  v13 = 1;
  v14 = 0;
  sub_803A5D4((unsigned __int8 *)v9, v10, 0);
  strcpy(v9, "{a\"");
  v10[0] = 2;
  sub_802FD28((int)&byte_200010FE, 4);
  v12 = v4;
  v11 = &byte_200010FE;
  v13 = 1;
  v14 = 0;
  sub_803A5D4((unsigned __int8 *)v9, v10, 0);
  switch ( byte_20001102 )
  {
    case 1:
      v7 = 43;
      break;
    case 0:
      goto LABEL_10;
    case 3:
      v7 = 123;
      break;
    default:
      if ( (unsigned __int8)byte_20001102 >= 3u )
      {
LABEL_10:
        v9[0] = 0;
LABEL_11:
        qmemcpy(&v9[1], "a\"\n", 3);
        sub_803A48C((unsigned __int8 *)v9, v0, v5, v6);
        switch ( byte_20001103 )
        {
          case 0:
            v12 = 4;
            v8 = (const char *)&unk_80587A0;
            goto LABEL_19;
          case 1:
            v12 = 3;
            v8 = (const char *)&unk_8058798;
            goto LABEL_19;
          case 2:
            v12 = 5;
            v8 = "RTTY";
            goto LABEL_19;
          case 3:
            v12 = 3;
            v8 = (const char *)&unk_8058790;
            goto LABEL_19;
          case 4:
            v12 = 3;
            v8 = (const char *)&unk_8058794;
            goto LABEL_19;
          case 5:
            v12 = 4;
            v8 = (const char *)&unk_805879C;
            goto LABEL_19;
          case 6:
            v12 = 3;
            v8 = (const char *)&unk_805878C;
LABEL_19:
            v11 = (char *)v8;
            break;
          default:
            break;
        }
        v9[0] = -94;
        qmemcpy(&v9[1], "[$", 2);
        v10[0] = 2;
        v13 = 2;
        v14 = 0;
        JUMPOUT(0x805A2D6);
      }
      v7 = 83;
      break;
  }
  v9[0] = v7;
  v0 = 37;
  goto LABEL_11;
}

