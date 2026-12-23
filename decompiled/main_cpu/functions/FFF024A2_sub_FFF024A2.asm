; ============================================================================
; Function: sub_FFF024A2
; Address:  0xFFF024A2 - 0xFFF024BF (size=29 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF06068 (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF06525 (sub_FFF0644B) [Code_Near_Call]
;   <- 0xFFF12709 (sub_FFF126F2) [Code_Near_Call]
;   <- 0xFFF1278D (sub_FFF1272E) [Code_Near_Call]
;   <- 0xFFF1B62F (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1B6F7 (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1B6FE (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1B705 (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1B70C (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1B795 (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1B79C (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1B7FC (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1B80D (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1BE23 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1D0A2 (sub_FFF1CF3E) [Code_Near_Call]
; ============================================================================

sub_FFF024A2:
  ; XREF IN: 0xFFF06068(Code_Near_Call), 0xFFF06525(Code_Near_Call), 0xFFF12709(Code_Near_Call), 0xFFF1278D(Code_Near_Call), 0xFFF1B62F(Code_Near_Call), 0xFFF1B6F7(Code_Near_Call), 0xFFF1B6FE(Code_Near_Call), 0xFFF1B705(Code_Near_Call), ... (+7)
  FFF024A2  7EA2              push.l  r2
  FFF024A4  5B12              movu.b  r1, r2
loc_FFF024A6:
  ; XREF IN: 0xFFF024BA(Code_Near_Jump)
  FFF024A6  FB1A5F01          mov.l   #15Fh, r1
loc_FFF024AA:
  ; XREF IN: 0xFFF024B6(Code_Near_Jump)
  FFF024AA  03                nop
  FFF024AB  03                nop
  FFF024AC  03                nop
  FFF024AD  03                nop
  FFF024AE  03                nop
  FFF024AF  03                nop
  FFF024B0  03                nop
  FFF024B1  03                nop
  FFF024B2  03                nop
  FFF024B3  03                nop
  FFF024B4  6011              sub     #1, r1
  FFF024B6  21F4              bne.b   loc_FFF024AA  ; XREF OUT: 0xFFF024AA:loc_FFF024AA
  FFF024B8  6012              sub     #1, r2
  FFF024BA  21EC              bne.b   loc_FFF024A6  ; XREF OUT: 0xFFF024A6:loc_FFF024A6
  FFF024BC  7EB2              pop     r2
  FFF024BE  02                rts
