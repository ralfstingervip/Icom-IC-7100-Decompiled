; ============================================================================
; Function: sub_FFF5945E
; Address:  0xFFF5945E - 0xFFF594E1 (size=131 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5904D (sub_FFF59035) [Code_Near_Call]
;   <- 0xFFF59A05 (sub_FFF599DD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF5C70C (sub_FFF5C70C) [Code_Near_Call]
;   -> 0xFFF59275 (sub_FFF59275) [Code_Near_Call]
; ============================================================================

sub_FFF5945E:
  ; XREF IN: 0xFFF5904D(Code_Near_Call), 0xFFF59A05(Code_Near_Call)
  FFF5945E  6E67              pushm   r6-r7
  FFF59460  5F17              movu.w  r1, r7
  FFF59462  FB1212630000      mov.l   #byte_6312, r1  ; XREF OUT: 0x00006312:byte_6312
  FFF59468  6613              mov.l   #1, r3
  FFF5946A  EF72              mov.l   r7, r2
  FFF5946C  053416FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF59470  EF71              mov.l   r7, r1
  FFF59472  059A3200          bsr.a   sub_FFF5C70C  ; XREF OUT: 0xFFF5C70C:sub_FFF5C70C
  FFF59476  FB1283630000      mov.l   #byte_6383, r1  ; XREF OUT: 0x00006383:byte_6383
  FFF5947C  6603              mov.l   #0, r3
  FFF5947E  EF72              mov.l   r7, r2
  FFF59480  052016FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF59484  FB1265640000      mov.l   #byte_6465, r1  ; XREF OUT: 0x00006465:byte_6465
  FFF5948A  6603              mov.l   #0, r3
  FFF5948C  EF72              mov.l   r7, r2
  FFF5948E  051216FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF59492  FB12F4630000      mov.l   #byte_63F4, r1  ; XREF OUT: 0x000063F4:byte_63F4
  FFF59498  6603              mov.l   #0, r3
  FFF5949A  EF72              mov.l   r7, r2
  FFF5949C  050416FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF594A0  FB12D3CE0000      mov.l   #byte_CED3, r1  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF594A6  6603              mov.l   #0, r3
  FFF594A8  EF72              mov.l   r7, r2
  FFF594AA  05F615FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF594AE  FB626E430000      mov.l   #byte_436E, r6  ; XREF OUT: 0x0000436E:byte_436E
  FFF594B4  FDC175            shll    #1, r7, r5
  FFF594B7  4B56              add     r5, r6
  FFF594B9  5C61              movu.w  [r6], r1
  FFF594BB  76018403          cmp     #384h, r1
  FFF594BF  221B              bgeu.b  loc_FFF594DA  ; XREF OUT: 0xFFF594DA:loc_FFF594DA
  FFF594C1  EF72              mov.l   r7, r2
  FFF594C3  39B2FD            bsr.w   sub_FFF59275  ; XREF OUT: 0xFFF59275:sub_FFF59275
  FFF594C6  76018403          cmp     #384h, r1
  FFF594CA  2310              bltu.b  loc_FFF594DA  ; XREF OUT: 0xFFF594DA:loc_FFF594DA
  FFF594CC  5C62              movu.w  [r6], r2
  FFF594CE  FB12D6640000      mov.l   #byte_64D6, r1  ; XREF OUT: 0x000064D6:byte_64D6
  FFF594D4  6613              mov.l   #1, r3
  FFF594D6  05CA15FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
loc_FFF594DA:
  ; XREF IN: 0xFFF594BF(Code_Near_Jump), 0xFFF594CA(Code_Near_Jump)
  FFF594DA  F869FFFF          mov.w   #-1, [r6]
  FFF594DE  3F6702            rtsd    #8, r6-r7
