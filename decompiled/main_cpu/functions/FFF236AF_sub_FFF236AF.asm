; ============================================================================
; Function: sub_FFF236AF
; Address:  0xFFF236AF - 0xFFF23709 (size=90 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF236AF:
  ; XREF IN: 0xFFF7F66C(Data_Offset)
  FFF236AF  6040              sub     #4, sp
  FFF236B1  0583B201          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF236B5  055DB301          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF236B9  F80400            mov.b   #0, 4+var_4[sp]
  FFF236BC  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF236C2  F54706            btst    #7, 6[r4].b
  FFF236C5  FCE402            bmgeu   #1, [sp].b
  FFF236C8  F54005            btst    #0, 5[r4].b
  FFF236CB  FCE002            bmgeu   #0, [sp].b
  FFF236CE  5801              movu.b  4+var_4[sp], r1
  FFF236D0  6614              mov.l   #1, r4
  FFF236D2  6633              mov.l   #3, r3
  FFF236D4  6602              mov.l   #0, r2
  FFF236D6  058875FF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF236DA  C301              mov.b   r1, 4+var_4[sp]
  FFF236DC  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF236E2  F401              btst    #1, [sp].b
  FFF236E4  FCFDF206          bmgeu   #7, 6[r15].b
  FFF236E8  F400              btst    #0, [sp].b
  FFF236EA  FCE1F205          bmgeu   #0, 5[r15].b
  FFF236EE  050AB801          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF236F2  05F3BCFE          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF236F6  6602              mov.l   #0, r2
  FFF236F8  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF236FE  6614              mov.l   #1, r4
  FFF23700  EF23              mov.l   r2, r3
  FFF23702  394EB5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23705  6611              mov.l   #1, r1
  FFF23707  6701              rtsd    #1
