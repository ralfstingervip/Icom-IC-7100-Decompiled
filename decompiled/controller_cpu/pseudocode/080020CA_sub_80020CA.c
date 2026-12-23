// Function: sub_80020CA @ 0x080020CA
_WORD *__fastcall sub_80020CA(_WORD *result, _WORD *a2)
{
  __int16 v2; // r2
  __int16 v3; // r3
  __int16 v4; // r4
  bool v5; // zf

  result[16] &= ~0x100u;
  v2 = result[2];
  v3 = result[14] & 0xFF8C | *a2;
  v4 = result[16] & 0xFDFF | ((a2[4] | a2[1]) << 8);
  v5 = result == (_WORD *)&unk_40012C00;
  if ( result != (_WORD *)&unk_40012C00 )
    v5 = result == (_WORD *)&unk_40013400;
  if ( v5 )
  {
    v4 = result[16] & 0xF1FF | ((a2[4] | a2[1]) << 8) & 0xF3FF | (a2[5] << 8) & 0xFBFF | (a2[2] << 8);
    v2 = v2 & 0xCFFF | (16 * (a2[6] | a2[7]));
  }
  result[2] = v2;
  result[14] = v3;
  result[30] = a2[3];
  result[16] = v4;
  return result;
}

