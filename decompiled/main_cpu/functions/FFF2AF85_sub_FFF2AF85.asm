; ============================================================================
; Function: sub_FFF2AF85
; Address:  0xFFF2AF85 - 0xFFF2AF92 (size=13 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF25408 (sub_FFF253DE) [Code_Near_Call]
;   <- 0xFFF27137 (sub_FFF27052) [Code_Near_Call]
;   <- 0xFFF272E5 (sub_FFF27237) [Code_Near_Call]
;   <- 0xFFF2AB07 (sub_FFF2AAC9) [Code_Near_Call]
;   <- 0xFFF2AB4D (sub_FFF2AB29) [Code_Near_Call]
;   <- 0xFFF3A74B (sub_FFF3A690) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2AF64 (sub_FFF2AF64) [Code_Near_Jump]
; ============================================================================

sub_FFF2AF85:
  ; XREF IN: 0xFFF25408(Code_Near_Call), 0xFFF27137(Code_Near_Call), 0xFFF272E5(Code_Near_Call), 0xFFF2AB07(Code_Near_Call), 0xFFF2AB4D(Code_Near_Call), 0xFFF3A74B(Code_Near_Call)
  FFF2AF85  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AF8B  5B12              movu.b  r1, r2
  FFF2AF8D  59514C            movu.b  4Ch[r5], r1
  FFF2AF90  2ED4              bra.b   sub_FFF2AF64  ; XREF OUT: 0xFFF2AF64:sub_FFF2AF64
