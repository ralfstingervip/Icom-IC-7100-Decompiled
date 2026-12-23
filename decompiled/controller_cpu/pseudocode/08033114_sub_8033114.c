// Function: sub_8033114 @ 0x08033114
int sub_8033114()
{
  int v0; // r8
  int i; // r4
  _DWORD *v2; // r2
  __int16 j; // r3
  int v4; // r1
  _BYTE *v5; // r0
  char v6; // r1
  char *v7; // r1
  _DWORD *v8; // r0
  int *v9; // r1
  int v10; // r1
  int v11; // r1
  unsigned __int16 *v12; // r0

  sub_8030648(&dword_20013440, 0x24u);
  HIBYTE(dword_20013440) = 1;
  v0 = sub_803337C();
  if ( !v0 )
  {
    for ( i = 0; ; i = (unsigned __int8)(i + 1) )
    {
      if ( i > 12 )
      {
        sub_8040C28();
        HIBYTE(dword_20013440) = 0;
        sub_8040C7A();
        return v0;
      }
      if ( (byte_8066F14[i] & 0xF0) != 0x30 )
      {
        byte_20013464[2 * i] = i;
        byte_20013464[2 * i + 1] = i;
      }
      v4 = byte_8066F14[i] & 0xF0;
      switch ( v4 )
      {
        case 32:
          v5 = *(&off_8066F70 + i);
          v6 = 0;
LABEL_21:
          *v5 = v6;
          continue;
        case 48:
          *((_BYTE *)*(&off_8066F70 + i) + 6) = (byte_8066F14[i] & 2) != 0;
          if ( (byte_8066F14[i] & 6) != 0 )
            sub_8033490(i);
          break;
        case 64:
          *((_BYTE *)*(&off_8066F70 + i) + 6) = 16;
          if ( (byte_8066F14[i] & 2) != 0 )
            sub_8040BB4(i, *(&off_8066F70 + i), dword_8066F60[i]);
          break;
        case 80:
          v5 = (_BYTE *)sub_8033258();
          v6 = *v7;
          goto LABEL_21;
        case 96:
          v8 = (_DWORD *)sub_8033258();
          v10 = *v9;
LABEL_28:
          *v8 = v10;
          continue;
        case 112:
          *(_WORD *)*(&off_8066F70 + i) = 0;
          *((_WORD *)*(&off_8066F70 + i) + 1) = 0;
          break;
        case 144:
          v8 = *(&off_8066F70 + i);
          v10 = 0;
          goto LABEL_28;
        case 160:
          v11 = (int)*(&off_8066F70 + i);
          v12 = (unsigned __int16 *)dword_8066F60[i];
          v2 = (_DWORD *)*((_DWORD *)v12 + 1);
          *(_DWORD *)v11 = v2;
          for ( j = 1; ; j = *(_WORD *)(v11 + 4) + 1 )
          {
            *(_WORD *)(v11 + 4) = j;
            if ( *(unsigned __int16 *)(v11 + 4) >= (unsigned int)*v12 )
              break;
            *v2 = (char *)v2 + v12[1];
            v2 = (_DWORD *)((char *)v2 + v12[1]);
          }
          *v2 = 0;
          break;
      }
    }
  }
  return v0;
}

