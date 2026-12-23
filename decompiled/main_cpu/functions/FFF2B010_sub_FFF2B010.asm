; ============================================================================
; Function: sub_FFF2B010
; Address:  0xFFF2B010 - 0xFFF2B021 (size=17 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2A644 (sub_FFF2A632) [Code_Near_Call]
;   <- 0xFFF2AB14 (sub_FFF2AAC9) [Code_Near_Call]
;   <- 0xFFF2AB5A (sub_FFF2AB29) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2AFF0 (sub_FFF2AFF0) [Code_Near_Jump]
; ============================================================================

sub_FFF2B010:
  ; XREF IN: 0xFFF2A644(Code_Near_Call), 0xFFF2AB14(Code_Near_Call), 0xFFF2AB5A(Code_Near_Call)
  FFF2B010  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2B016  EF23              mov.l   r2, r3
  FFF2B018  5B12              movu.b  r1, r2
  FFF2B01A  59514C            movu.b  4Ch[r5], r1
  FFF2B01D  5B33              movu.b  r3, r3
  FFF2B01F  2ED1              bra.b   sub_FFF2AFF0  ; XREF OUT: 0xFFF2AFF0:sub_FFF2AFF0
