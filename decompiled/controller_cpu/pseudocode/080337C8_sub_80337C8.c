// Function: sub_80337C8 @ 0x080337C8
_DWORD *__fastcall sub_80337C8(_DWORD *result, int a2)
{
  result[1] = result[1] & 0xFFF0FEFF | *(_DWORD *)a2 | (*(char *)(a2 + 4) << 8);
  result[2] = result[2] & 0xFFF1F7FD | *(_DWORD *)(a2 + 12) | *(_DWORD *)(a2 + 8) | (2 * *(char *)(a2 + 5));
  result[11] = result[11] & 0xFF0FFFFF | ((unsigned __int8)(*(_BYTE *)(a2 + 16) - 1) << 20);
  return result;
}

