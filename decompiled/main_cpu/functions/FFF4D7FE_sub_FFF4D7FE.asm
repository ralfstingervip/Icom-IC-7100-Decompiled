; ============================================================================
; Function: sub_FFF4D7FE
; Address:  0xFFF4D7FE - 0xFFF4D804 (size=28 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF26233 (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF2A6B0 (sub_FFF2A690) [Code_Near_Call]
;   <- 0xFFF3DB10 (sub_FFF3DAA5) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4D7FE..0xFFF4D804 ---
sub_FFF4D7FE:
  ; XREF IN: 0xFFF26233(Code_Near_Call), 0xFFF2A6B0(Code_Near_Call), 0xFFF3DB10(Code_Near_Call)
  FFF4D7FE  5B22              movu.b  r2, r2
  FFF4D800  042F9A00          bra.a   loc_FFF5722F  ; XREF OUT: 0xFFF5722F:loc_FFF5722F
; --- Chunk 0xFFF5722F..0xFFF57245 ---
loc_FFF5722F:
  ; XREF IN: 0xFFF4D800(Code_Near_Jump)
  FFF5722F  5B23              movu.b  r2, r3
  FFF57231  6183              cmp     #8, r3
  FFF57233  2504              bleu.b  loc_FFF57237  ; XREF OUT: 0xFFF57237:loc_FFF57237
  FFF57235  6683              mov.l   #8, r3
loc_FFF57237:
  ; XREF IN: 0xFFF57233(Code_Near_Jump)
  FFF57237  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF5723D  A8CD              mov.l   0Ch[r4], r5
  FFF5723F  715229            add     #29h, r5, r2 ; ')'
  FFF57242  7F8F              smovf
  FFF57244  02                rts
