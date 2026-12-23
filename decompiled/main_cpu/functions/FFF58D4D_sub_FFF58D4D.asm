; ============================================================================
; Function: sub_FFF58D4D
; Address:  0xFFF58D4D - 0xFFF58D65 (size=24 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF1F62D (sub_FFF1F60A) [Code_Near_Call]
;   <- 0xFFF4D12B (sub_FFF4D11F) [Code_Near_Call]
;   <- 0xFFF4D13E (sub_FFF4D11F) [Code_Near_Call]
;   <- 0xFFF50F1D (sub_FFF50F09) [Code_Near_Call]
;   <- 0xFFF51D85 (sub_FFF51D49) [Code_Near_Call]
;   <- 0xFFF570C3 (sub_FFF57094) [Code_Near_Call]
;   <- 0xFFF5728C (sub_FFF57275) [Code_Near_Call]
;   <- 0xFFF583E3 (sub_FFF583B3) [Code_Near_Call]
;   <- 0xFFF58D1A (sub_FFF58CD1) [Code_Near_Call]
;   <- 0xFFF598A8 (sub_FFF4D0E7) [Code_Near_Call]
;   <- 0xFFF598CE (sub_FFF4D0E7) [Code_Near_Call]
;   <- 0xFFF59929 (sub_FFF4D0F5) [Code_Near_Call]
;   <- 0xFFF5994F (sub_FFF4D0F5) [Code_Near_Call]
;   <- 0xFFF5999E (sub_FFF59960) [Code_Near_Call]
;   <- 0xFFF599B9 (sub_FFF59960) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF58D4D:
  ; XREF IN: 0xFFF1F62D(Code_Near_Call), 0xFFF4D12B(Code_Near_Call), 0xFFF4D13E(Code_Near_Call), 0xFFF50F1D(Code_Near_Call), 0xFFF51D85(Code_Near_Call), 0xFFF570C3(Code_Near_Call), 0xFFF5728C(Code_Near_Call), 0xFFF583E3(Code_Near_Call), ... (+7)
  FFF58D4D  FB5299C70000      mov.l   #byte_C799, r5  ; XREF OUT: 0x0000C799:byte_C799
  FFF58D53  5F11              movu.w  r1, r1
  FFF58D55  FED152            movu.w  [r1, r5], r2
  FFF58D58  FB1283630000      mov.l   #byte_6383, r1  ; XREF OUT: 0x00006383:byte_6383
  FFF58D5E  052B1DFC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF58D62  5B11              movu.b  r1, r1
  FFF58D64  02                rts
