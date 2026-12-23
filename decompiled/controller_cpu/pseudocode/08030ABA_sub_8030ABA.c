// Function: sub_8030ABA @ 0x08030ABA
int sub_8030ABA()
{
  int result; // r0
  unsigned int v1; // r10
  unsigned int v2; // r9
  int v3; // r0
  int v4; // r1
  bool v5; // cc
  unsigned int v6; // r0
  unsigned int v7; // r0
  char v8; // r4
  unsigned int v9; // r1
  __int16 v10; // r0
  unsigned int v11; // r0
  unsigned int v12; // r1
  __int16 v13; // r0
  unsigned int v14; // r6
  unsigned int v15; // r0
  bool v16; // zf
  __int16 v17; // [sp+8h] [bp-30h] BYREF
  __int16 v18; // [sp+Ah] [bp-2Eh]
  unsigned __int16 v19; // [sp+Ch] [bp-2Ch] BYREF
  __int16 v20; // [sp+Eh] [bp-2Ah]
  __int16 v21; // [sp+10h] [bp-28h] BYREF
  __int16 v22; // [sp+12h] [bp-26h]

  if ( byte_20001F6C != 1 )
  {
    result = sub_8001E2E((int)&GPIOC_CRL, 1024);
    if ( result )
      return result;
    word_20001F6E = sub_80307C8(0);
    word_20001F70 = sub_80307C8(1);
    LOBYTE(word_20001F14) = 0;
    result = 1;
    goto LABEL_46;
  }
  result = (unsigned __int8)word_20001F14;
  if ( (unsigned __int8)word_20001F14 < 0xAu )
    return result;
  if ( !sub_8001E2E((int)&GPIOC_CRL, 1024) )
  {
    v1 = sub_80307C8(0);
    v2 = sub_80307C8(1);
    if ( (byte_20001F94 & 1) != 0 )
    {
      LOBYTE(v17) = byte_20001FBB;
      v8 = byte_20001FBC;
      v9 = (unsigned __int16)(v1 - word_20001F6E);
      if ( (_WORD)v1 != word_20001F6E )
      {
        if ( v1 < (unsigned __int16)word_20001F6E )
        {
          v9 = (unsigned __int16)(word_20001F6E - v1);
          v10 = v1 + 8;
        }
        else
        {
          v10 = v1 - 8;
        }
        if ( v9 >= 9 )
        {
          word_20001F6E = v10;
          v19 = word_20001F70;
          v17 = word_20001FA6;
          v18 = word_20001FA2;
          v22 = sub_8030754((unsigned __int16)word_20001F70, &v17, (unsigned __int16 *)&word_20001F98, 2, 1, 1);
          v17 = word_20001FA4;
          v18 = word_20001FA0;
          v21 = sub_8030754(v19, &v17, (unsigned __int16 *)&word_20001F9C, 2, 1, 1);
          v11 = sub_8030754((unsigned __int16)word_20001F6E, &v21, word_80310DC, 2, 0, 0);
          if ( v11 >= 0xC8 )
            LOBYTE(v11) = -57;
          LOBYTE(v17) = -57 - v11;
        }
      }
      v12 = (unsigned __int16)(v2 - word_20001F70);
      if ( (_WORD)v2 != word_20001F70 )
      {
        if ( v2 < (unsigned __int16)word_20001F70 )
        {
          v12 = (unsigned __int16)(word_20001F70 - v2);
          v13 = v2 + 8;
        }
        else
        {
          v13 = v2 - 8;
        }
        if ( v12 >= 9 )
        {
          word_20001F70 = v13;
          v14 = (unsigned __int16)word_20001F6E;
          v19 = word_20001F9E;
          v20 = word_20001F9A;
          v22 = sub_8030754((unsigned __int16)word_20001F6E, &v19, (unsigned __int16 *)&word_20001FA0, 2, 1, 1);
          v19 = word_20001F9C;
          v20 = word_20001F98;
          v21 = sub_8030754(v14, &v19, (unsigned __int16 *)&word_20001FA4, 2, 1, 1);
          v15 = sub_8030754((unsigned __int16)word_20001F70, &v21, word_80310E0, 2, 0, 0);
          if ( v15 >= 0x80 )
            LOBYTE(v15) = 127;
          v8 = 127 - v15;
        }
      }
      v16 = (unsigned __int8)v17 == (unsigned __int8)byte_20001FBB;
      if ( (unsigned __int8)v17 == (unsigned __int8)byte_20001FBB )
        v16 = v8 == byte_20001FBC;
      if ( v16 )
        goto LABEL_42;
      __disable_irq();
      byte_20001FBB = v17;
      byte_20001FBC = v8;
    }
    else
    {
      v3 = (__int16)(v1 - word_20001F6E);
      v4 = (__int16)(v2 - word_20001F70);
      if ( v3 < 0 )
        v3 = -v3;
      if ( v4 < 0 )
        v4 = -v4;
      word_20001F6E = v1;
      word_20001F70 = v2;
      v5 = (__int16)v3 < 33;
      if ( (__int16)v3 < 33 )
        v5 = (__int16)v4 < 33;
      if ( !v5 )
        goto LABEL_42;
      v17 = word_20001FA6;
      v18 = word_20001FA2;
      v20 = sub_8030754(v2, &v17, (unsigned __int16 *)&word_20001F98, 2, 1, 1);
      v17 = word_20001FA4;
      v18 = word_20001FA0;
      v19 = sub_8030754(v2, &v17, (unsigned __int16 *)&word_20001F9C, 2, 1, 1);
      v6 = sub_8030754(v1, &v19, word_80310DC, 2, 0, 0);
      if ( v6 >= 0xC8 )
        LOBYTE(v6) = -57;
      LOBYTE(v17) = -57 - v6;
      v19 = word_20001F9E;
      v20 = word_20001F9A;
      v22 = sub_8030754(v1, &v19, (unsigned __int16 *)&word_20001FA0, 2, 1, 1);
      v19 = word_20001F9C;
      v20 = word_20001F98;
      v21 = sub_8030754(v1, &v19, (unsigned __int16 *)&word_20001FA4, 2, 1, 1);
      v7 = sub_8030754(v2, &v21, word_80310E0, 2, 0, 0);
      if ( v7 >= 0x80 )
        LOBYTE(v7) = 127;
      __disable_irq();
      byte_20001FBB = v17;
      byte_20001FBC = 127 - v7;
      byte_20001F94 |= 1u;
    }
    __enable_irq();
    if ( byte_20001E24 != 4 )
      byte_20001FB6 = 1;
LABEL_42:
    result = (int)&word_20001F10;
    LOBYTE(word_20001F14) = 0;
    return result;
  }
  __disable_irq();
  byte_20001FBB = 0;
  byte_20001FBC = 0;
  byte_20001F94 &= ~1u;
  __enable_irq();
  if ( byte_20001E24 != 4 )
    byte_20001FB6 = 1;
  result = 0;
LABEL_46:
  byte_20001F6C = result;
  return result;
}

