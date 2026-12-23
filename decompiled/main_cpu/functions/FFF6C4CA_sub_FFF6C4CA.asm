; ============================================================================
; Function: sub_FFF6C4CA
; Address:  0xFFF6C4CA - 0xFFF6C533 (size=105 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C7F7 (sub_FFF6C663) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1B592 (sub_FFF1B592) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF6C4CA:
  ; XREF IN: 0xFFF6C7F7(Code_Near_Call)
  FFF6C4CA  6E68              pushm   r6-r8
  FFF6C4CC  60C0              sub     #0Ch, sp
  FFF6C4CE  EF18              mov.l   r1, r8
  FFF6C4D0  5F21              movu.w  r2, r1
  FFF6C4D2  EF37              mov.l   r3, r7
  FFF6C4D4  6606              mov.l   #0, r6
  FFF6C4D6  76011027          cmp     #2710h, r1
  FFF6C4DA  2854              bge.b   loc_FFF6C52E  ; XREF OUT: 0xFFF6C52E:loc_FFF6C52E
  FFF6C4DC  6604              mov.l   #0, r4
  FFF6C4DE  6613              mov.l   #1, r3
  FFF6C4E0  FB2EFFFF00        mov.l   #byte_FFFF, r2  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF6C4E5  05ADF0FA          bsr.a   sub_FFF1B592  ; XREF OUT: 0xFFF1B592:sub_FFF1B592
  FFF6C4E9  EF12              mov.l   r1, r2
  FFF6C4EB  EF01              mov.l   sp, r1
  FFF6C4ED  6633              mov.l   #3, r3
  FFF6C4EF  051BE5FA          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF6C4F3  EF02              mov.l   sp, r2
  FFF6C4F5  710104            add     #0Ch+var_8, sp, r1
  FFF6C4F8  6633              mov.l   #3, r3
  FFF6C4FA  05D8E7FA          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF6C4FE  710204            add     #0Ch+var_8, sp, r2
  FFF6C501  EF24              mov.l   r2, r4
  FFF6C503  6603              mov.l   #0, r3
loc_FFF6C505:
  ; XREF IN: 0xFFF6C514(Code_Near_Jump)
  FFF6C505  5845              movu.b  [r4], r5
  FFF6C507  755530            cmp     #30h, r5 ; '0'
  FFF6C50A  210C              bne.b   loc_FFF6C516  ; XREF OUT: 0xFFF6C516:loc_FFF6C516
  FFF6C50C  6213              add     #1, r3
  FFF6C50E  5B33              movu.b  r3, r3
  FFF6C510  6214              add     #1, r4
  FFF6C512  6143              cmp     #4, r3
  FFF6C514  29F1              blt.b   loc_FFF6C505  ; XREF OUT: 0xFFF6C505:loc_FFF6C505
loc_FFF6C516:
  ; XREF IN: 0xFFF6C50A(Code_Near_Jump)
  FFF6C516  6655              mov.l   #5, r5
  FFF6C518  4335              sub     r3, r5
  FFF6C51A  5B56              movu.b  r5, r6
  FFF6C51C  4B32              add     r3, r2
  FFF6C51E  EF81              mov.l   r8, r1
  FFF6C520  EF63              mov.l   r6, r3
  FFF6C522  7F8F              smovf
  FFF6C524  4B68              add     r6, r8
  FFF6C526  C387              mov.b   r7, [r8]
  FFF6C528  6226              add     #2, r6
  FFF6C52A  C5080901          mov.b   0Ch+var_3[sp], 1[r8]
loc_FFF6C52E:
  ; XREF IN: 0xFFF6C4DA(Code_Near_Jump)
  FFF6C52E  5B61              movu.b  r6, r1
  FFF6C530  3F6806            rtsd    #18h, r6-r8
