// Function: sub_8002300 @ 0x08002300
int __fastcall sub_8002300(int result, __int16 a2)
{
  *(_WORD *)(result + 28) = a2 | *(_WORD *)(result + 28) & 0xFFF7;
  return result;
}

