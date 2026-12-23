// Function: sub_8065D9C @ 0x08065D9C
unsigned int __fastcall sub_8065D9C(int a1, int a2, int a3, unsigned int a4)
{
  unsigned int result; // r0
  const char *v5; // r0
  unsigned __int8 v6[4]; // [sp+0h] [bp-18h] BYREF
  unsigned __int8 v7[4]; // [sp+4h] [bp-14h] BYREF
  const char *v8; // [sp+8h] [bp-10h]
  char v9; // [sp+Ch] [bp-Ch]
  char v10; // [sp+Dh] [bp-Bh]
  char v11; // [sp+Eh] [bp-Ah]

  qmemcpy(v6, "7^\\", 3);
  v6[3] = 16;
  sub_803AC5C(v6, 0, 1, a4);
  qmemcpy(v6, ">a&", 3);
  v7[0] = 2;
  v9 = 8;
  v8 = "SSB TBW";
  v10 = 0;
  v11 = 0;
  sub_803A5D4(v6, v7, 0);
  qmemcpy(v6, "ja ", 3);
  v7[0] = 2;
  v10 = 1;
  v11 = 0;
  result = (unsigned __int8)byte_200013B9;
  if ( !byte_200013B9 )
  {
    v9 = 5;
    v5 = "WIDE";
    goto LABEL_8;
  }
  if ( byte_200013B9 == 2 )
  {
    v9 = 4;
    v5 = (const char *)&unk_8066014;
    goto LABEL_8;
  }
  if ( (unsigned __int8)byte_200013B9 < 2u )
  {
    v9 = 4;
    v5 = (const char *)&unk_8066010;
LABEL_8:
    v8 = v5;
    return sub_803A5D4(v6, v7, 0);
  }
  return result;
}

