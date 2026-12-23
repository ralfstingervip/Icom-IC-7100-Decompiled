; ============================================================================
; Function: sub_FFF5B4AB
; Address:  0xFFF5B4AB - 0xFFF5B56C (size=193 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5C53E (sub_FFF5C4C1) [Code_Near_Call]
;   <- 0xFFF5C5D9 (sub_FFF5C4C1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF5C07A (sub_FFF5C07A) [Code_Near_Jump]
; ============================================================================

sub_FFF5B4AB:
  ; XREF IN: 0xFFF5C53E(Code_Near_Call), 0xFFF5C5D9(Code_Near_Call)
  FFF5B4AB  6E6C              pushm   r6-r12
  FFF5B4AD  FB9260D10000      mov.l   #byte_D160, r9  ; XREF OUT: 0x0000D160:byte_D160
  FFF5B4B3  5B3B              movu.b  r3, r11
  FFF5B4B5  4B9B              add     r9, r11
  FFF5B4B7  58B5              movu.b  [r11], r5
  FFF5B4B9  EF2C              mov.l   r2, r12
  FFF5B4BB  4B51              add     r5, r1
  FFF5B4BD  5B17              movu.b  r1, r7
  FFF5B4BF  713801            add     #1, r3, r8
  FFF5B4C2  4757              cmp     r5, r7
  FFF5B4C4  2805              bge.b   loc_FFF5B4C9  ; XREF OUT: 0xFFF5B4C9:loc_FFF5B4C9
  FFF5B4C6  7547FF            mov.l   #-1, r7
loc_FFF5B4C9:
  ; XREF IN: 0xFFF5B4C4(Code_Near_Jump)
  FFF5B4C9  FBF21EFF0000      mov.l   #byte_FF1E, r15  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5B4CF  59F20D            movu.b  0Dh[r15], r2
  FFF5B4D2  2E0F              bra.b   loc_FFF5B4E1  ; XREF OUT: 0xFFF5B4E1:loc_FFF5B4E1
loc_FFF5B4D4:
  ; XREF IN: 0xFFF5B4E6(Code_Near_Jump)
  FFF5B4D4  FEC895            movu.b  [r8, r9], r5
  FFF5B4D7  4725              cmp     r2, r5
  FFF5B4D9  2806              bge.b   loc_FFF5B4DF  ; XREF OUT: 0xFFF5B4DF:loc_FFF5B4DF
  FFF5B4DB  FC1757            min     r5, r7
  FFF5B4DE  0A                bra.s   loc_FFF5B4E8  ; XREF OUT: 0xFFF5B4E8:loc_FFF5B4E8
loc_FFF5B4DF:
  ; XREF IN: 0xFFF5B4D9(Code_Near_Jump)
  FFF5B4DF  6218              add     #1, r8
loc_FFF5B4E1:
  ; XREF IN: 0xFFF5B4D2(Code_Near_Jump)
  FFF5B4E1  5B88              movu.b  r8, r8
  FFF5B4E3  75581B            cmp     #1Bh, r8
  FFF5B4E6  23EE              bltu.b  loc_FFF5B4D4  ; XREF OUT: 0xFFF5B4D4:loc_FFF5B4D4
loc_FFF5B4E8:
  ; XREF IN: 0xFFF5B4DE(Code_Near_Jump)
  FFF5B4E8  5B77              movu.b  r7, r7
  FFF5B4EA  4727              cmp     r2, r7
  FFF5B4EC  2830              bge.b   loc_FFF5B51C  ; XREF OUT: 0xFFF5B51C:loc_FFF5B51C
  FFF5B4EE  4372              sub     r7, r2
  FFF5B4F0  5B23              movu.b  r2, r3
  FFF5B4F2  FBA2FCD00000      mov.l   #byte_D0FC, r10  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5B4F8  FF26A7            add     r10, r7, r6
  FFF5B4FB  6103              cmp     #0, r3
  FFF5B4FD  202A              beq.b   loc_FFF5B527  ; XREF OUT: 0xFFF5B527:loc_FFF5B527
  FFF5B4FF  716501            add     #1, r6, r5
  FFF5B502  4765              cmp     r6, r5
  FFF5B504  2A0A              bgt.b   loc_FFF5B50E  ; XREF OUT: 0xFFF5B50E:loc_FFF5B50E
  FFF5B506  EF51              mov.l   r5, r1
  FFF5B508  EF62              mov.l   r6, r2
  FFF5B50A  7F8F              smovf
  FFF5B50C  2E1B              bra.b   loc_FFF5B527  ; XREF OUT: 0xFFF5B527:loc_FFF5B527
loc_FFF5B50E:
  ; XREF IN: 0xFFF5B504(Code_Near_Jump)
  FFF5B50E  FF2153            add     r5, r3, r1
  FFF5B511  FF2263            add     r6, r3, r2
  FFF5B514  6011              sub     #1, r1
  FFF5B516  6012              sub     #1, r2
  FFF5B518  7F8B              smovb
  FFF5B51A  2E0D              bra.b   loc_FFF5B527  ; XREF OUT: 0xFFF5B527:loc_FFF5B527
loc_FFF5B51C:
  ; XREF IN: 0xFFF5B4EC(Code_Near_Jump)
  FFF5B51C  FBA2FCD00000      mov.l   #byte_D0FC, r10  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5B522  FF26A2            add     r10, r2, r6
  FFF5B525  EF27              mov.l   r2, r7
loc_FFF5B527:
  ; XREF IN: 0xFFF5B4FD(Code_Near_Jump), 0xFFF5B50C(Code_Near_Jump), 0xFFF5B51A(Code_Near_Jump)
  FFF5B527  C36C              mov.b   r12, [r6]
  FFF5B529  5BC2              movu.b  r12, r2
  FFF5B52B  FB121EFF0000      mov.l   #byte_FF1E, r1  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5B531  6603              mov.l   #0, r3
  FFF5B533  056DF5FB          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF5B537  FBF21EFF0000      mov.l   #byte_FF1E, r15  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5B53D  59F20D            movu.b  0Dh[r15], r2
  FFF5B540  2E13              bra.b   loc_FFF5B553  ; XREF OUT: 0xFFF5B553:loc_FFF5B553
loc_FFF5B542:
  ; XREF IN: 0xFFF5B556(Code_Near_Jump)
  FFF5B542  FF2498            add     r9, r8, r4
  FFF5B545  5845              movu.b  [r4], r5
  FFF5B547  4725              cmp     r2, r5
  FFF5B549  2806              bge.b   loc_FFF5B54F  ; XREF OUT: 0xFFF5B54F:loc_FFF5B54F
  FFF5B54B  6215              add     #1, r5
  FFF5B54D  C345              mov.b   r5, [r4]
loc_FFF5B54F:
  ; XREF IN: 0xFFF5B549(Code_Near_Jump)
  FFF5B54F  6218              add     #1, r8
  FFF5B551  5B88              movu.b  r8, r8
loc_FFF5B553:
  ; XREF IN: 0xFFF5B540(Code_Near_Jump)
  FFF5B553  75581B            cmp     #1Bh, r8
  FFF5B556  23EC              bltu.b  loc_FFF5B542  ; XREF OUT: 0xFFF5B542:loc_FFF5B542
  FFF5B558  44B2              cmp     [r11], r2
  FFF5B55A  2A04              bgt.b   loc_FFF5B55E  ; XREF OUT: 0xFFF5B55E:loc_FFF5B55E
  FFF5B55C  C3B7              mov.b   r7, [r11]
loc_FFF5B55E:
  ; XREF IN: 0xFFF5B55A(Code_Near_Jump)
  FFF5B55E  6212              add     #1, r2
  FFF5B560  C7F20D            mov.b   r2, 0Dh[r15]
  FFF5B563  EFA1              mov.l   r10, r1
  FFF5B565  6602              mov.l   #0, r2
  FFF5B567  6F6C              popm    r6-r12
  FFF5B569  38110B            bra.w   sub_FFF5C07A  ; XREF OUT: 0xFFF5C07A:sub_FFF5C07A
