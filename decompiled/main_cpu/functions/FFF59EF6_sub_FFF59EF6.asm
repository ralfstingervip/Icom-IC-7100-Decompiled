; ============================================================================
; Function: sub_FFF59EF6
; Address:  0xFFF59EF6 - 0xFFF59F3F (size=73 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5A36F (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A481 (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A598 (sub_FFF5A4AD) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF59DB4 (sub_FFF59DB4) [Code_Near_Call]
;   -> 0xFFF59DA0 (sub_FFF59DA0) [Code_Near_Call]
;   -> 0xFFF59DC8 (sub_FFF59DC8) [Code_Near_Call]
;   -> 0xFFF5A09C (sub_FFF5A09C) [Code_Near_Call]
;   -> 0xFFF59B9F (sub_FFF59B9F) [Code_Near_Call]
;   -> 0xFFF5A161 (sub_FFF5A161) [Code_Near_Call]
;   -> 0xFFF5A0CF (sub_FFF5A0CF) [Code_Near_Call]
; ============================================================================

sub_FFF59EF6:
  ; XREF IN: 0xFFF5A36F(Code_Near_Call), 0xFFF5A481(Code_Near_Call), 0xFFF5A598(Code_Near_Call)
  FFF59EF6  6E68              pushm   r6-r8
  FFF59EF8  EF17              mov.l   r1, r7
  FFF59EFA  EF28              mov.l   r2, r8
  FFF59EFC  39B8FE            bsr.w   sub_FFF59DB4  ; XREF OUT: 0xFFF59DB4:sub_FFF59DB4
  FFF59EFF  EF16              mov.l   r1, r6
  FFF59F01  7551FF            cmp     #-1, r1
  FFF59F04  1E                bne.s   loc_FFF59F0A  ; XREF OUT: 0xFFF59F0A:loc_FFF59F0A
  FFF59F05  399BFE            bsr.w   sub_FFF59DA0  ; XREF OUT: 0xFFF59DA0:sub_FFF59DA0
  FFF59F08  EF16              mov.l   r1, r6
loc_FFF59F0A:
  ; XREF IN: 0xFFF59F04(Code_Near_Jump)
  FFF59F0A  EF61              mov.l   r6, r1
  FFF59F0C  39BCFE            bsr.w   sub_FFF59DC8  ; XREF OUT: 0xFFF59DC8:sub_FFF59DC8
  FFF59F0F  FB120CD00000      mov.l   #byte_D00C, r1  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59F15  6672              mov.l   #7, r2
  FFF59F17  398501            bsr.w   sub_FFF5A09C  ; XREF OUT: 0xFFF5A09C:sub_FFF5A09C
  FFF59F1A  EF61              mov.l   r6, r1
  FFF59F1C  6216              add     #1, r6
  FFF59F1E  EF72              mov.l   r7, r2
  FFF59F20  5B66              movu.b  r6, r6
  FFF59F22  397DFC            bsr.w   sub_FFF59B9F  ; XREF OUT: 0xFFF59B9F:sub_FFF59B9F
  FFF59F25  6674              mov.l   #7, r4
  FFF59F27  7543FF            mov.l   #-1, r3
  FFF59F2A  EF71              mov.l   r7, r1
  FFF59F2C  EF62              mov.l   r6, r2
  FFF59F2E  393302            bsr.w   sub_FFF5A161  ; XREF OUT: 0xFFF5A161:sub_FFF5A161
  FFF59F31  6673              mov.l   #7, r3
  FFF59F33  5B81              movu.b  r8, r1
  FFF59F35  EF62              mov.l   r6, r2
  FFF59F37  399801            bsr.w   sub_FFF5A0CF  ; XREF OUT: 0xFFF5A0CF:sub_FFF5A0CF
  FFF59F3A  EF61              mov.l   r6, r1
  FFF59F3C  3F6803            rtsd    #0Ch, r6-r8
