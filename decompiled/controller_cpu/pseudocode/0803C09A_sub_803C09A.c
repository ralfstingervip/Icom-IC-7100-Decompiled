// Function: sub_803C09A @ 0x0803C09A
unsigned __int8 *__fastcall sub_803C09A(
        unsigned __int8 a1,
        unsigned __int8 a2,
        unsigned __int8 a3,
        unsigned __int8 a4,
        int a5,
        char a6)
{
  unsigned __int8 v7[4]; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v8[4]; // [sp+Ch] [bp-1Ch] BYREF
  int v9; // [sp+10h] [bp-18h]
  char v10; // [sp+14h] [bp-14h]
  char v11; // [sp+15h] [bp-13h]
  char v12; // [sp+16h] [bp-12h]

  v7[0] = a1;
  v7[1] = a2;
  v7[2] = a3;
  v7[3] = a4;
  v8[0] = 3;
  v10 = a6;
  v9 = a5;
  v11 = 1;
  v12 = 0;
  return sub_803AA9A(v7, 42, v8, 0, 0, 0);
}

