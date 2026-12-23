// Function: sub_80322A0 @ 0x080322A0
int sub_80322A0()
{
  __int64 v0; // r2
  char v1; // r1
  bool v2; // zf
  __int16 v3; // r3
  int v5; // [sp+0h] [bp-8h]

  LODWORD(v0) = sub_8001E3E((int)&GPIOD_CRL) & 3;
  BYTE1(v5) = byte_20001E3B;
  LOBYTE(v5) = byte_20001E3C;
  if ( (_DWORD)v0 != 3 )
  {
    HIDWORD(v0) = (unsigned __int8)byte_20001F1F;
    if ( byte_20001F1F == 1 )
    {
      if ( (_DWORD)v0 == 2 )
      {
        v3 = v5 + 1;
LABEL_15:
        LOWORD(v5) = v3;
      }
    }
    else if ( v0 == 0x200000001LL )
    {
      v3 = v5 - 1;
      goto LABEL_15;
    }
    byte_20001E3B = BYTE1(v5);
    byte_20001E3C = v5;
    byte_20001F1E = v0;
    v1 = -1;
    goto LABEL_17;
  }
  if ( byte_20001F1E == 1 )
  {
    if ( (unsigned __int8)byte_20001F1F == 255 )
    {
      v1 = 1;
LABEL_17:
      byte_20001F1F = v1;
    }
  }
  else
  {
    v2 = byte_20001F1E == 2;
    if ( byte_20001F1E == 2 )
      v2 = (unsigned __int8)byte_20001F1F == 255;
    if ( v2 )
    {
      v1 = 2;
      goto LABEL_17;
    }
  }
  return v5;
}

