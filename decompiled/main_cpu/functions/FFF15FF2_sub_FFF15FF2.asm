; ============================================================================
; Function: sub_FFF15FF2
; Address:  0xFFF15FF2 - 0xFFF1604D (size=91 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF15732 (sub_FFF15713) [Code_Near_Call]
;   <- 0xFFF157BB (sub_FFF1578B) [Code_Near_Call]
;   <- 0xFFF23FEC (sub_FFF23FCF) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF1B3E2 (sub_FFF1B3E2) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF160A6 (sub_FFF160A6) [Code_Near_Call]
;   -> 0xFFF1604D (sub_FFF1604D) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF15FF2:
  ; XREF IN: 0xFFF15732(Code_Near_Call), 0xFFF157BB(Code_Near_Call), 0xFFF23FEC(Code_Near_Call)
  FFF15FF2  6E68              pushm   r6-r8
  FFF15FF4  FBF2E0050000      mov.l   #byte_5E0, r15  ; XREF OUT: 0x000005E0:byte_5E0
  FFF15FFA  59F405            movu.b  5[r15], r4
  FFF15FFD  ECF7              mov.l   [r15], r7
  FFF15FFF  59F604            movu.b  4[r15], r6
  FFF16002  4B47              add     r4, r7
  FFF16004  EF71              mov.l   r7, r1
  FFF16006  4346              sub     r4, r6
  FFF16008  05DA5300          bsr.a   sub_FFF1B3E2  ; XREF OUT: 0xFFF1B3E2:sub_FFF1B3E2
  FFF1600C  EF18              mov.l   r1, r8
  FFF1600E  EF71              mov.l   r7, r1
  FFF16010  5B62              movu.b  r6, r2
  FFF16012  05585300          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF16016  6101              cmp     #0, r1
  FFF16018  2127              bne.b   loc_FFF1603F  ; XREF OUT: 0xFFF1603F:loc_FFF1603F
  FFF1601A  FBF2E0050000      mov.l   #byte_5E0, r15  ; XREF OUT: 0x000005E0:byte_5E0
  FFF16020  59F506            movu.b  6[r15], r5
  FFF16023  6115              cmp     #1, r5
  FFF16025  201A              beq.b   loc_FFF1603F  ; XREF OUT: 0xFFF1603F:loc_FFF1603F
  FFF16027  6118              cmp     #1, r8
  FFF16029  2016              beq.b   loc_FFF1603F  ; XREF OUT: 0xFFF1603F:loc_FFF1603F
  FFF1602B  6108              cmp     #0, r8
  FFF1602D  18                bne.s   loc_FFF16035  ; XREF OUT: 0xFFF16035:loc_FFF16035
  FFF1602E  5875              movu.b  [r7], r5
  FFF16030  755520            cmp     #20h, r5 ; ' '
  FFF16033  210C              bne.b   loc_FFF1603F  ; XREF OUT: 0xFFF1603F:loc_FFF1603F
loc_FFF16035:
  ; XREF IN: 0xFFF1602D(Code_Near_Jump)
  FFF16035  59F505            movu.b  5[r15], r5
  FFF16038  6105              cmp     #0, r5
  FFF1603A  12                beq.s   loc_FFF16044  ; XREF OUT: 0xFFF16044:loc_FFF16044
  FFF1603B  396B00            bsr.w   sub_FFF160A6  ; XREF OUT: 0xFFF160A6:sub_FFF160A6
  FFF1603E  0E                bra.s   loc_FFF16044  ; XREF OUT: 0xFFF16044:loc_FFF16044
loc_FFF1603F:
  ; XREF IN: 0xFFF16018(Code_Near_Jump), 0xFFF16025(Code_Near_Jump), 0xFFF16029(Code_Near_Jump), 0xFFF16033(Code_Near_Jump)
  FFF1603F  6611              mov.l   #1, r1
  FFF16041  390C00            bsr.w   sub_FFF1604D  ; XREF OUT: 0xFFF1604D:sub_FFF1604D
loc_FFF16044:
  ; XREF IN: 0xFFF1603A(Code_Near_Jump), 0xFFF1603E(Code_Near_Jump)
  FFF16044  05C47D03          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF16048  6601              mov.l   #0, r1
  FFF1604A  3F6803            rtsd    #0Ch, r6-r8
