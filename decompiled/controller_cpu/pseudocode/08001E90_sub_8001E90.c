// Function: sub_8001E90 @ 0x08001E90
int __fastcall sub_8001E90(int *a1)
{
  int v1; // r0
  int v2; // r0
  int v4; // [sp+0h] [bp-8h]

  if ( a1 != (int *)&unk_40012C00 )
  {
    if ( a1 == &TIM2_CR1 )
    {
      sub_8001D12(1, 1);
      v2 = 1;
    }
    else if ( a1 == &TIM3_CR1 )
    {
      sub_8001D12(2, 1);
      v2 = 2;
    }
    else if ( a1 == &TIM4_CR1 )
    {
      sub_8001D12(4, 1);
      v2 = 4;
    }
    else if ( a1 == &TIM5_CR1 )
    {
      sub_8001D12(8, 1);
      v2 = 8;
    }
    else if ( a1 == &TIM6_CR1 )
    {
      sub_8001D12(16, 1);
      v2 = 16;
    }
    else if ( a1 == &TIM7_CR1 )
    {
      sub_8001D12(32, 1);
      v2 = 32;
    }
    else
    {
      if ( a1 == (int *)&unk_40013400 )
      {
        sub_8001D00(0x2000, 1);
        v1 = 0x2000;
        return sub_8001D00(v1, 0);
      }
      if ( a1 == (int *)&unk_40014C00 )
      {
        sub_8001D00(0x80000, 1);
        v1 = 0x80000;
        return sub_8001D00(v1, 0);
      }
      if ( a1 == (int *)&unk_40015000 )
      {
        sub_8001D00(0x100000, 1);
        v1 = 0x100000;
        return sub_8001D00(v1, 0);
      }
      if ( a1 == (int *)&unk_40015400 )
      {
        sub_8001D00(0x200000, 1);
        v1 = 0x200000;
        return sub_8001D00(v1, 0);
      }
      if ( a1 == (int *)&unk_40001800 )
      {
        sub_8001D12(64, 1);
        v2 = 64;
      }
      else if ( a1 == (int *)&unk_40001C00 )
      {
        sub_8001D12(128, 1);
        v2 = 128;
      }
      else
      {
        if ( a1 != (int *)&unk_40002000 )
        {
          if ( a1 == (int *)&unk_40014000 )
          {
            sub_8001D00(0x10000, 1);
            v1 = 0x10000;
          }
          else if ( a1 == (int *)&unk_40014400 )
          {
            sub_8001D00(0x20000, 1);
            v1 = 0x20000;
          }
          else
          {
            if ( a1 != (int *)&unk_40014800 )
              return v4;
            sub_8001D00(0x40000, 1);
            v1 = 0x40000;
          }
          return sub_8001D00(v1, 0);
        }
        sub_8001D12(256, 1);
        v2 = 256;
      }
    }
    return sub_8001D12(v2, 0);
  }
  sub_8001D00(2048, 1);
  v1 = 2048;
  return sub_8001D00(v1, 0);
}

