// Function: sub_803C1F4 @ 0x0803C1F4
int __fastcall sub_803C1F4(unsigned __int8 *a1, int a2, int a3, int a4)
{
  int result; // r0
  bool v8; // zf
  unsigned int v9; // r7
  unsigned __int8 *v10; // r6
  char v11; // r9
  char v12; // r0
  unsigned int v13; // r1
  int v14; // r2
  int v15; // r0
  unsigned __int8 *v16; // r2
  int v17; // r2
  int v18; // r2
  _WORD v19[18]; // [sp+Ch] [bp-24h] BYREF

  result = 0;
  v19[0] = 0;
  v8 = a1 == 0;
  if ( a1 )
    v8 = a3 == 0;
  if ( !v8 )
  {
    sub_803A48C(a1, 38, a3, a4);
    if ( byte_20001072 )
    {
      sub_802EEAC(*a1, 0x2Bu, a1[2]);
      sub_802EEAC(*a1, 0x47u, a1[2]);
      sub_802EEAC(*a1, 0x63u, a1[2]);
    }
    v9 = 0;
    v10 = (unsigned __int8 *)a3;
    v11 = 15;
    do
    {
      a1[1] = v11;
      byte_20001F0D = 0;
      byte_20001F0E = 0;
      if ( a2 )
        v12 = 7;
      else
        v12 = 3;
      byte_20001F04 = v12;
      result = 255;
      v13 = v10[9];
      if ( v13 == 1 )
      {
        result = v10[10];
        v14 = v10[11];
        if ( (unsigned __int16)(result + ((_WORD)v14 << 8)) < 0xADu )
        {
          v15 = 20 * (result + (v14 << 8));
          v16 = (unsigned __int8 *)&unk_805B75C;
LABEL_21:
          result = v16[v15];
LABEL_22:
          switch ( result )
          {
            case 0:
              result = sub_8040F7C(a3);
              break;
            case 1:
              result = sub_80410E0(a3);
              break;
            case 2:
              result = sub_804414C(a3, a1, v9, a2, (char *)v19 + 1, v19);
              break;
            case 3:
              result = sub_8041338(a3);
              break;
            case 4:
              result = sub_8041510(a3);
              break;
            case 5:
              result = sub_8041746(a3);
              break;
            case 6:
              result = sub_8041890(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 7:
              result = sub_804192E(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 8:
              result = sub_8041A7A(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 9:
              result = sub_8041B98(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 10:
              result = sub_8041C5C(a3);
              break;
            case 11:
              result = sub_8041DFC(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 12:
              result = sub_8041E90(a3);
              break;
            case 13:
              result = sub_804205E(a3, a1, v9);
              break;
            case 14:
              result = sub_80420DE(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 15:
              result = sub_80421E0(a3, a1, v9);
              break;
            case 16:
              result = sub_804229C(a3);
              break;
            case 17:
              result = sub_8042430(a3);
              break;
            case 18:
              result = sub_80425C8(a3);
              break;
            case 19:
              result = sub_80427B6(a3);
              break;
            case 20:
              result = sub_8044354(a3, a1, v9, a2, (char *)v19 + 1, v19);
              break;
            case 21:
              result = sub_8042950(a3);
              break;
            case 22:
              result = sub_8042B58(a3);
              break;
            case 23:
              result = sub_8042F78(a3);
              break;
            case 24:
              result = sub_8042D42(a3);
              break;
            case 25:
              result = sub_8044718(a3);
              break;
            case 26:
              result = sub_8043126(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 27:
              result = sub_80432BE(a3, a1, v9);
              break;
            case 28:
              result = sub_80434A4(a3);
              break;
            case 29:
              result = sub_8043B1C(a3, a1, v9, a2, (char *)v19 + 1, v19);
              break;
            case 30:
              result = sub_8043688(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 31:
              result = sub_8043710(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 32:
              result = sub_8043764(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 33:
              result = sub_80438FA(a3, a1, v9);
              break;
            case 34:
              result = sub_804397C(a3, a1, v9);
              break;
            case 35:
              result = sub_8043A00(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 36:
              result = sub_8043CC4(a3);
              break;
            case 37:
              result = sub_8044514(a3, a1, v9);
              break;
            case 38:
              result = sub_804463C(a3, a1, v9, a2, (char *)v19 + 1, v19);
              break;
            case 39:
              result = sub_8043F1C(a3);
              break;
            case 40:
              result = sub_80448D4(a3);
              break;
            case 41:
              result = sub_8044D1A(a3);
              break;
            case 42:
              result = sub_8044C6A(a3);
              break;
            case 43:
              result = sub_8044CA8(a3);
              break;
            default:
              break;
          }
        }
      }
      else
      {
        if ( !v10[9] )
          goto LABEL_22;
        if ( v13 == 3 )
        {
          result = v10[10];
          v18 = v10[11];
          if ( (unsigned __int16)(result + ((_WORD)v18 << 8)) < 0x42u )
          {
            v15 = 12 * (result + (v18 << 8));
            v16 = (unsigned __int8 *)&unk_8065844;
            goto LABEL_21;
          }
        }
        else
        {
          if ( v13 >= 3 )
            goto LABEL_22;
          result = v10[10];
          v17 = v10[11];
          if ( (unsigned __int16)(result + ((_WORD)v17 << 8)) < 0x104u )
          {
            result = byte_80559A4[0x2000 * v17 + 5 + 32 * result];
            goto LABEL_22;
          }
        }
      }
      ++v9;
      v11 += 28;
      v10 += 25;
    }
    while ( v9 < 4 );
  }
  return result;
}

