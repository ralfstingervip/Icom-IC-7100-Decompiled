// Function: sub_8040C7A @ 0x08040C7A
// positive sp value has been detected, the output may be wrong!
int sub_8040C7A()
{
  void *v0; // r6
  int v1; // r7
  char (**v7)[20]; // r5
  int v8; // r0
  int v9; // r2
  int *v10; // r1
  unsigned int v11; // r4
  unsigned int *v12; // r3
  void **v13; // r4
  unsigned int v14; // r6
  unsigned int *v15; // r3
  void *v16; // r6
  int v17; // r0
  int (*v18)(void); // lr
  __int16 v20; // [sp-10h] [bp-10h]
  int v21; // [sp-Ch] [bp-Ch]
  int v22; // [sp-8h] [bp-8h]
  int v23; // [sp-4h] [bp-4h]

  byte_20013447 = 0;
  word_2001344A = 0;
  _R0 = 0;
  __asm { MSR.W   BASEPRI, R0 }
  v7 = &off_8066FA4;
  v8 = sub_80332A0((int)&off_8066FA4);
  if ( !v8 )
  {
    while ( 1 )
      ;
  }
  v9 = (int)*(&off_8066F70 + v8);
  v10 = &dword_20013440;
  v11 = *(unsigned __int8 *)(v9 + 7);
  v12 = *(unsigned int **)(v9 + 12);
  if ( v11 == 2 )
    goto LABEL_5;
  if ( v11 != 3 )
  {
    v11 = *v12;
    v7 = (char (**)[20])v12[1];
    v0 = (void *)v12[2];
    v1 = v12[3];
    v12 += 8;
LABEL_5:
    v8 = linux_eabi_syscall(v1, (void *)v8, &dword_20013440, (void *)v9, v12, (void *)v11, v7, v0);
  }
  v13 = *(void ***)&(*v7[1])[4 * v8];
  v14 = (unsigned int)v13[1];
  *(v12 - 3) = (unsigned int)sub_8066FC0;
  *(v12 - 2) = v14;
  *(v12 - 1) = 0x1000000;
  v15 = v12 - 7;
  v16 = *v13;
  *(v15 - 2) = -7;
  *(v15 - 1) = (unsigned int)v16;
  v17 = linux_eabi_syscall(0x1000000, (void *)v8, v10, (void *)v9, v15 - 3, v13, (void *)0xFFFFFFF9, v16);
  *(_WORD *)(v21 + 10) = v20;
  v18 = *(int (**)(void))(v23 + 4);
  *(_BYTE *)(v21 + 9) = *(_BYTE *)(v22 + 9);
  *(_DWORD *)(v22 + 12) = 0;
  return v18();
}

