// Function: Loader_Main @ 0x2000023A
void __noreturn Loader_Main()
{
  unsigned __int8 v0; // r5
  int v1; // r6
  _UNKNOWN **v2; // r4
  char v3; // r0
  char v4; // r3
  int v5; // r0
  unsigned __int8 v6[4]; // [sp+0h] [bp-98h] BYREF
  unsigned __int8 v7[148]; // [sp+4h] [bp-94h] BYREF

  v6[0] = 0;
  v0 = 1;
  v1 = 0;
  v2 = off_200002CC[0];
  while ( 1 )
  {
    v3 = sub_20000064();
    v4 = *((_BYTE *)v2 + 3074);
    v5 = (unsigned __int8)(v3 ^ (v4 + *((_BYTE *)v2 + 3073)));
    *((_BYTE *)v2 + 3073) = v5;
    *((_BYTE *)v2 + 3074) = v4 + 1;
    switch ( v5 )
    {
      case 254:
        goto LABEL_2;
      case 253:
        if ( v0 >= 2u )
        {
          sub_20000168((int)v2, v7, v0, v6);
LABEL_2:
          v0 = 1;
          v1 = 0;
        }
        break;
      case 255:
        v1 = 1;
        break;
      default:
        if ( v0 < 0x85u )
        {
          if ( v1 )
            LOBYTE(v5) = v5 | 0xF0;
          v1 = 0;
          v7[v0++ - 1] = v5;
        }
        else
        {
          v0 = 1;
        }
        break;
    }
  }
}

