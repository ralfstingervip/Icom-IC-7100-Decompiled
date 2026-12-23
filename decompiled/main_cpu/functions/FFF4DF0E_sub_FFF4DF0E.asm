; ============================================================================
; Function: sub_FFF4DF0E
; Address:  0xFFF4DF0E - 0xFFF4DF2A (size=28 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF0B827 (sub_FFF0B80F) [Code_Near_Call]
;   <- 0xFFF2EB9B (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF4628B (sub_FFF4627D) [Code_Near_Call]
;   <- 0xFFF4DF6F (sub_FFF4DF5F) [Code_Near_Call]
;   <- 0xFFF4DFF3 (sub_FFF4DFD2) [Code_Near_Jump]
;   <- 0xFFF4E01E (sub_FFF4E02F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Jump]
; ============================================================================

sub_FFF4DF0E:
  ; XREF IN: 0xFFF0B827(Code_Near_Call), 0xFFF2EB9B(Code_Near_Call), 0xFFF4628B(Code_Near_Call), 0xFFF4DF6F(Code_Near_Call), 0xFFF4DFF3(Code_Near_Jump), 0xFFF4E01E(Code_Near_Call)
  FFF4DF0E  5B24              movu.b  r2, r4
  FFF4DF10  6603              mov.l   #0, r3
  FFF4DF12  6014              sub     #1, r4
  FFF4DF14  751414            mul     #14h, r4
  FFF4DF17  7335B9B501        add     #1B5B9h, r3, r5
  FFF4DF1C  EF12              mov.l   r1, r2
  FFF4DF1E  FF2154            add     r5, r4, r1
  FFF4DF21  4331              sub     r3, r1
  FFF4DF23  754314            mov.l   #14h, r3
  FFF4DF26  048896FC          bra.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
