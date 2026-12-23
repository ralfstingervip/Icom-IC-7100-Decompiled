// Function: sub_8064790 @ 0x08064790
_DWORD *sub_8064790()
{
  __disable_irq();
  sub_803310C((int)byte_200017B4, 952);
  sub_8030688(byte_200017B4, dword_8064848, 0x3B8u);
  sub_8030688(dword_200013FC, (int *)byte_200017B4, 0x3B8u);
  __enable_irq();
  return sub_8030688(&dword_20001044, dword_200013FC, 0x3B8u);
}

