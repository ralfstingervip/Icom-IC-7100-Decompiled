// Function: sub_80603D8 @ 0x080603D8
__int64 __fastcall sub_80603D8(signed int a1, int a2, int a3, _BYTE *a4)
{
  int v7; // r7
  int v8; // r0
  int v9; // r5
  int v10; // r3
  void *v11; // r2
  void *v12; // r2
  void *v13; // r2
  int v15; // r1
  char *v16; // r2
  int v17; // r12
  char v18; // r1
  __int64 v19; // [sp+0h] [bp-28h]

  v7 = 34;
  *a4 = 18;
  a4[2] = -1;
  v8 = sub_8060D34(a1, a2, &unk_8066A50, 6);
  LOBYTE(v9) = v8;
  if ( v8 != 255 )
  {
    if ( v8 == 17 )
    {
      v15 = 0;
      if ( byte_20001F72 )
      {
        v16 = &byte_20001C01;
        LODWORD(v19) = (unsigned __int8)(byte_20001C01 - 4);
        while ( 1 )
        {
          v17 = !byte_2000106D || v15 ? (unsigned __int8)*v16 : (unsigned __int8)(byte_20001C01 - 4);
          if ( a1 >= v7 && a1 < v17 + v7
            || v15 == (unsigned __int8)byte_20001F72 - 1 && v7 < a1 && (unsigned int)a1 < 0xA6 )
          {
            break;
          }
          v7 = (unsigned __int8)(v7 + v17);
          ++v15;
          v16 += 2;
          if ( v15 >= (unsigned __int8)byte_20001F72 )
            goto LABEL_33;
        }
        v18 = byte_20001F73 + v15;
        if ( !v17 )
          --v18;
        a4[2] = v18;
      }
LABEL_33:
      if ( sub_8030588((int)&dword_20001044 + (unsigned __int8)byte_20001F73 + 46, (unsigned __int8)byte_20001F72, 21) )
        a4[2] |= 0x80u;
    }
    goto LABEL_15;
  }
  if ( byte_2000106D == 2 )
  {
    v10 = 17;
    v11 = &unk_806050C;
  }
  else
  {
    v10 = 13;
    v11 = &unk_8060564;
  }
  v9 = sub_8060D34(a1, a2, v11, v10);
  if ( v9 == 255 )
  {
    v12 = (byte_20001119 & 0x20) != 0 ? &unk_80605A8 : &unk_80605B4;
    v9 = sub_8060D34(a1, a2, v12, 2);
    if ( v9 == 255 )
    {
      if ( (byte_20001119 & 0x10) != 0 )
        v13 = &unk_80605CC;
      else
        v13 = &unk_80605C0;
      v9 = sub_8060D34(a1, a2, v13, 2);
    }
  }
  if ( v9 != 255 )
LABEL_15:
    a4[1] = v9;
  return v19;
}

