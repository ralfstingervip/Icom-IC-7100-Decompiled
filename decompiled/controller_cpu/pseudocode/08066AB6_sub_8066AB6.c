// Function: sub_8066AB6 @ 0x08066AB6
void __noreturn sub_8066AB6()
{
  int v0; // r1
  int v1; // r2
  int v2; // r3
  int v3; // r0
  int v4; // r1
  int v5; // r2
  int v6; // r3
  int v7; // r0
  int v8; // r1
  int v9; // r2
  int v10; // r3
  int v11; // r0
  int v12; // r1
  int v13; // r2
  int v14; // r3
  char v15[4]; // [sp+0h] [bp-20h] BYREF
  _WORD v16[14]; // [sp+4h] [bp-1Ch] BYREF

  sub_8064390();
  byte_20001FB4 = 0;
  byte_20001FB5 = 0;
  byte_20001FB6 = 0;
  byte_20001FB7 = 0;
  sub_8031BA6();
  sub_80314EE((unsigned __int8)byte_2000104A);
  sub_8001CEE(1, 1);
  sub_80022AE((int)v16);
  v16[0] = 31;
  v16[2] = 152;
  sub_800203C(TIM2_CR1, (int)v16);
  v15[0] = 28;
  v15[1] = 1;
  v15[2] = 1;
  v15[3] = 1;
  sub_8033924(v15);
  sub_80022D4(0x40000000, 1, 1);
  sub_80022C0((__int16 *)TIM2_CR1, 1);
  sub_8040BD8(0xAu);
  sub_8040BD8(0xBu);
  if ( (unsigned __int8)byte_20001E24 != 4 )
  {
    if ( (unsigned __int8)byte_20001E24 < 5u )
    {
      while ( 1 )
      {
        do
        {
LABEL_5:
          v3 = sub_80315E4();
          v7 = sub_8031B00(v3, v4, v5, v6);
          sub_80323AC(v7, v8, v9, v10);
          sub_8044F64();
          sub_8031DD8();
          sub_8032526();
          sub_803264A();
          sub_8032960();
          sub_80647CE();
          v11 = sub_80647F6();
          sub_8031182(v11, v12, v13, v14);
        }
        while ( byte_20001FB6 != 1 );
        byte_20001FB6 = 0;
        byte_20001FB5 = 1;
        sub_8031584();
      }
    }
    sub_8064C28((unsigned __int8)byte_20001E24, v0, v1, v2);
  }
  sub_8030E6A(0);
  goto LABEL_5;
}

