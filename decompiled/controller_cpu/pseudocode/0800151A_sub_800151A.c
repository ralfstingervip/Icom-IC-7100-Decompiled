// Function: sub_800151A @ 0x0800151A
void __noreturn sub_800151A()
{
  __int16 v0; // [sp+0h] [bp-20h] BYREF
  int v1; // [sp+4h] [bp-1Ch]
  unsigned __int8 v2[24]; // [sp+8h] [bp-18h] BYREF

  memset(v2, 0, 12);
  v0 = 0;
  __disable_irq();
  SCB_VTOR = (int)&Boot_VectorTable;
  dword_20000000 = (int)&unk_20000004 + 4;
  *(_BYTE *)(dword_20000000 + 0xC00) = 0;
  *(_BYTE *)(dword_20000000 + 3073) = 0;
  *(_BYTE *)(dword_20000000 + 3074) = 0;
  while ( sub_8001174(v2, (unsigned __int8 *)&v0 + 1, &v0) != 2 )
    ;
  LOBYTE(v1) = 0;
  sub_8001A9C(v1);
  if ( !sub_8001348() )
    (*(void (__fastcall **)(_DWORD))dword_20000000)(*(_DWORD *)dword_20000000);
  sub_8001152();
}

