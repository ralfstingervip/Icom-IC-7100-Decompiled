// Function: sub_800213C @ 0x0800213C
void __fastcall sub_800213C(_WORD *a1, _WORD *a2)
{
  __int16 v2; // r2
  __int16 v3; // r3
  bool v4; // zf

  a1[16] &= ~0x1000u;
  v2 = a1[2];
  v3 = a1[14] & 0x8CFF | (*a2 << 8);
  v4 = a1 == (_WORD *)&unk_40012C00;
  if ( a1 != (_WORD *)&unk_40012C00 )
    v4 = a1 == (_WORD *)&unk_40013400;
  if ( v4 )
    v2 = v2 & 0xBFFF | (a2[6] << 6);
  a1[2] = v2;
  a1[14] = v3;
  a1[32] = a2[3];
  JUMPOUT(0x8002136);
}

