; ============================================================================
; Function: sub_FFF7C385
; Address:  0xFFF7C385 - 0xFFF7C451 (size=204 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF7ADA2 (sub_FFF7AC43) [Code_Near_Call]
;   <- 0xFFF7C163 (sub_FFF7C0B4) [Code_Near_Call]
;   <- 0xFFF7C2A6 (sub_FFF7C236) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7C236 (sub_FFF7C236) [Code_Near_Call]
;   -> 0xFFF7C2BD (sub_FFF7C2BD) [Code_Near_Call]
;   -> 0xFFF7C218 (sub_FFF7C218) [Code_Near_Call]
; ============================================================================

sub_FFF7C385:
  ; XREF IN: 0xFFF7ADA2(Code_Near_Call), 0xFFF7C163(Code_Near_Call), 0xFFF7C2A6(Code_Near_Call)
  FFF7C385  6E6C              pushm   r6-r12
  FFF7C387  7100E8            add     #-18h, sp, sp
  FFF7C38A  E302              mov.l   r2, 18h+var_18[sp]
  FFF7C38C  A009              mov.l   r1, 18h+var_14[sp]
  FFF7C38E  E40002            mov.l   18h+var_18[sp], 18h+var_10[sp]
  FFF7C391  A089              mov.l   r1, 18h+var_C[sp]
  FFF7C393  A881              mov.l   18h+var_10[sp], r1
  FFF7C395  A88C              mov.l   18h+var_C[sp], r4
  FFF7C397  FDB415            shar    #14h, r1, r5
  FFF7C39A  6015              sub     #1, r5
  FFF7C39C  7605FE07          cmp     #7FEh, r5
  FFF7C3A0  230E              bltu.b  loc_FFF7C3AE  ; XREF OUT: 0xFFF7C3AE:loc_FFF7C3AE
  FFF7C3A2  EF42              mov.l   r4, r2
  FFF7C3A4  3992FE            bsr.w   sub_FFF7C236  ; XREF OUT: 0xFFF7C236:sub_FFF7C236
  FFF7C3A7  A082              mov.l   r2, 18h+var_10[sp]
  FFF7C3A9  A089              mov.l   r1, 18h+var_C[sp]
  FFF7C3AB  389F00            bra.w   loc_FFF7C44A  ; XREF OUT: 0xFFF7C44A:loc_FFF7C44A
loc_FFF7C3AE:
  ; XREF IN: 0xFFF7C3A0(Code_Near_Jump)
  FFF7C3AE  FDC115            shll    #1, r1, r5
  FFF7C3B1  6955              shlr    #15h, r5
  FFF7C3B3  6CB1              shll    #0Bh, r1
  FFF7C3B5  725C02FC          add     #-3FEh, r5, r12
  FFF7C3B9  79F1              bset    #1Fh, r1
  FFF7C3BB  FD9545            shlr    #15h, r4, r5
  FFF7C3BE  5751              or      r5, r1
  FFF7C3C0  FDCB4B            shll    #0Bh, r4, r11
  FFF7C3C3  7C0C              btst    #0, r12
  FFF7C3C5  200D              beq.b   loc_FFF7C3D2  ; XREF OUT: 0xFFF7C3D2:loc_FFF7C3D2
  FFF7C3C7  FDDF15            shll    #1Fh, r1, r5
  FFF7C3CA  681B              shlr    #1, r11
  FFF7C3CC  575B              or      r5, r11
  FFF7C3CE  6811              shlr    #1, r1
  FFF7C3D0  621C              add     #1, r12
loc_FFF7C3D2:
  ; XREF IN: 0xFFF7C3C5(Code_Near_Jump)
  FFF7C3D2  EFB2              mov.l   r11, r2
  FFF7C3D4  39E9FE            bsr.w   sub_FFF7C2BD  ; XREF OUT: 0xFFF7C2BD:sub_FFF7C2BD
  FFF7C3D7  A109              mov.l   r1, 18h+var_4[sp]
  FFF7C3D9  762100FC          and     #-400h, r1
  FFF7C3DD  78A1              bset    #0Ah, r1
  FFF7C3DF  EF2A              mov.l   r2, r10
  FFF7C3E1  EF19              mov.l   r1, r9
  FFF7C3E3  A102              mov.l   r2, 18h+var_8[sp]
  FFF7C3E5  FF35AA            mul     r10, r10, r5
  FFF7C3E8  EF21              mov.l   r2, r1
  FFF7C3EA  EF92              mov.l   r9, r2
  FFF7C3EC  EF58              mov.l   r5, r8
  FFF7C3EE  392AFE            bsr.w   sub_FFF7C218  ; XREF OUT: 0xFFF7C218:sub_FFF7C218
  FFF7C3F1  EF17              mov.l   r1, r7
  FFF7C3F3  FF36A9            mul     r10, r9, r6
  FFF7C3F6  EF92              mov.l   r9, r2
  FFF7C3F8  EF91              mov.l   r9, r1
  FFF7C3FA  391EFE            bsr.w   sub_FFF7C218  ; XREF OUT: 0xFFF7C218:sub_FFF7C218
  FFF7C3FD  FD9F65            shlr    #1Fh, r6, r5
  FFF7C400  6C16              shll    #1, r6
  FFF7C402  6C17              shll    #1, r7
  FFF7C404  4B16              add     r1, r6
  FFF7C406  FF3499            mul     r9, r9, r4
  FFF7C409  5757              or      r5, r7
  FFF7C40B  4716              cmp     r1, r6
  FFF7C40D  FCDB53            scltu.l r5
  FFF7C410  4B58              add     r5, r8
  FFF7C412  5746              or      r4, r6
  FFF7C414  4B78              add     r7, r8
  FFF7C416  6106              cmp     #0, r6
  FFF7C418  FCDB51            scne.l  r5
  FFF7C41B  5758              or      r5, r8
  FFF7C41D  681C              shlr    #1, r12
  FFF7C41F  438B              sub     r8, r11
  FFF7C421  FDD5A5            shll    #15h, r10, r5
  FFF7C424  68B9              shlr    #0Bh, r9
  FFF7C426  610B              cmp     #0, r11
  FFF7C428  FCDB48            scge.l  r4
  FFF7C42B  5759              or      r5, r9
  FFF7C42D  72C5FD03          add     #3FDh, r12, r5
  FFF7C431  68BA              shlr    #0Bh, r10
  FFF7C433  6D45              shll    #14h, r5
  FFF7C435  4B49              add     r4, r9
  FFF7C437  4B5A              add     r5, r10
  FFF7C439  4749              cmp     r4, r9
  FFF7C43B  2204              bgeu.b  loc_FFF7C43F  ; XREF OUT: 0xFFF7C43F:loc_FFF7C43F
  FFF7C43D  621A              add     #1, r10
loc_FFF7C43F:
  ; XREF IN: 0xFFF7C43B(Code_Near_Jump)
  FFF7C43F  6604              mov.l   #0, r4
  FFF7C441  650A              or      #0, r10
  FFF7C443  5794              or      r9, r4
  FFF7C445  E70A02            mov.l   r10, 18h+var_10[sp]
  FFF7C448  A08C              mov.l   r4, 18h+var_C[sp]
loc_FFF7C44A:
  ; XREF IN: 0xFFF7C3AB(Code_Near_Jump)
  FFF7C44A  A882              mov.l   18h+var_10[sp], r2
  FFF7C44C  A889              mov.l   18h+var_C[sp], r1
  FFF7C44E  3F6C0D            rtsd    #34h, r6-r12
