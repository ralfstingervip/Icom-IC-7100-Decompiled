// Function: sub_8066B96 @ 0x08066B96
void __fastcall __noreturn sub_8066B96(int a1, int a2, int a3, int a4)
{
  int v4; // r0
  int v5; // r1
  int v6; // r2
  int v7[10]; // [sp+0h] [bp-28h] BYREF

  v7[0] = a4;
  while ( 1 )
  {
    __disable_irq();
    sub_8066A70();
    dword_E000E280 = 0x10000000;
    __enable_irq();
    ((void (__fastcall *)(int))loc_8066C94)(-1);
    if ( byte_20001FB4 != 1 || (byte_20001FB4 = 0, sub_8031BA6(), (unsigned __int8)byte_20001E24 == 4) )
    {
      if ( byte_20001FB5 != 1 )
        goto LABEL_5;
    }
    else
    {
      byte_20001FB5 = 1;
    }
    if ( byte_2000104B == 1 )
    {
      byte_20001FB5 = 0;
      __disable_irq();
      v4 = byte_20001F94 & 1;
      v5 = (unsigned __int8)byte_20001FBB;
      v6 = (unsigned __int8)byte_20001FBC;
      __enable_irq();
      sub_805FE70(v4, v5, v6, (int)v7);
      __disable_irq();
      sub_8030688(&unk_20001E38, v7, 3u);
      __enable_irq();
    }
LABEL_5:
    if ( byte_20001FB7 == 1 )
    {
      byte_20001FB7 = 0;
      sub_80314EE((unsigned __int8)byte_2000104A);
    }
  }
}

