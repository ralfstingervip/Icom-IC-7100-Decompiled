// Function: sub_805FE70 @ 0x0805FE70
int __fastcall sub_805FE70(int a1, int a2, int a3, int a4)
{
  bool v8; // zf
  char *v9; // r0
  _DWORD v11[6]; // [sp+0h] [bp-18h] BYREF

  v11[0] = a4;
  sub_8030648(v11, 3u);
  if ( a1 )
  {
    BYTE1(v11[0]) = -1;
    if ( byte_20001360 )
    {
      LOBYTE(v11[0]) = byte_20001360;
      v8 = byte_20001360 == 2;
      if ( byte_20001360 != 2 )
        v8 = byte_20001360 == 3;
      if ( v8 )
      {
        sub_8060CD6(a2, a3, v11);
      }
      else if ( byte_20001360 == 4 )
      {
        sub_8060D08(a2, a3, v11);
      }
      else
      {
        if ( byte_20001360 != 7 )
          goto LABEL_55;
        sub_8060D1E(a2, a3, v11);
      }
    }
    else if ( byte_2000128E )
    {
      LOBYTE(v11[0]) = byte_2000128E;
      switch ( byte_2000128E )
      {
        case 1:
          sub_8060C4C(a2, a3, v11);
          break;
        case 0:
LABEL_55:
          LOBYTE(v11[0]) = -1;
          break;
        case 3:
          sub_8060C62(a2, a3, v11);
          break;
        default:
          if ( (unsigned __int8)byte_2000128E >= 3u )
          {
            if ( byte_2000128E == 5 )
            {
              sub_8060CC0(a2, a3, v11);
            }
            else
            {
              if ( (unsigned __int8)byte_2000128E >= 5u )
                goto LABEL_55;
              sub_8060C8E(a2, a3, v11);
            }
          }
          else
          {
            sub_8060C78(a2, a3, v11);
          }
          break;
      }
    }
    else
    {
      v9 = sub_8040724();
      LOBYTE(v11[0]) = *v9;
      switch ( *v9 )
      {
        case 1:
          sub_806011C(a2, a3, v9, v11);
          break;
        case 2:
          sub_8060180(a2, a3, v9, v11);
          break;
        case 3:
          sub_80601D4(a2, a3, v9, v11);
          break;
        case 4:
          sub_80601EE(a2, a3, v9, v11);
          break;
        case 5:
        case 6:
          sub_8060208(a2, a3, v9, v11);
          break;
        case 7:
          sub_806025C(a2, a3, v9, v11);
          break;
        case 8:
          sub_8060370(a2, a3, v9, v11);
          break;
        case 9:
          sub_8060356(a2, a3, v9, v11);
          break;
        case 10:
          sub_8060276(a2, a3, v9, v11);
          break;
        case 11:
          sub_8060290(a2, a3, v9, v11);
          break;
        case 12:
          sub_80602AA(a2, a3, v9, v11);
          break;
        case 13:
          sub_80602C4(a2, a3, v9, v11);
          break;
        case 14:
          sub_806038A(a2, a3, v9, v11);
          break;
        case 15:
          sub_80602DE(a2, a3, v9, v11);
          break;
        case 16:
          sub_80602F8(a2, a3, v9, v11);
          break;
        case 17:
          sub_806033C(a2, a3, v9, v11);
          break;
        case 18:
          sub_80603D8(a2, a3, v9, v11);
          break;
        case 19:
          sub_80605D8(a2, a3, v9, v11);
          break;
        case 20:
          sub_80605F2(a2, a3, v9, v11);
          break;
        case 21:
          sub_80603A4(a2, a3, v9, v11);
          break;
        case 22:
          sub_80603BE(a2, a3, v9, v11);
          break;
        case 23:
          sub_806060C(a2, a3, v9, v11);
          break;
        case 24:
          sub_8060630(a2, a3, v9, v11);
          break;
        case 25:
          sub_806067E(a2, a3, v9, v11);
          break;
        case 26:
          sub_8060698(a2, a3, v9, v11);
          break;
        case 27:
          sub_8060664(a2, a3, v9, v11);
          break;
        case 28:
          sub_806064A(a2, a3, v9, v11);
          break;
        case 31:
          sub_80606DC(a2, a3, v9, v11);
          break;
        case 32:
          sub_80606F6(a2, a3, v9, v11);
          break;
        default:
          goto LABEL_55;
      }
    }
  }
  *(_WORD *)a4 = v11[0];
  *(_BYTE *)(a4 + 2) = BYTE2(v11[0]);
  return v11[0];
}

