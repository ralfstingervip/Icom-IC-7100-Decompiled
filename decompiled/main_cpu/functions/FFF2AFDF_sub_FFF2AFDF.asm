; ============================================================================
; Function: sub_FFF2AFDF
; Address:  0xFFF2AFDF - 0xFFF2AFF0 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2A63B (sub_FFF2A632) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2AFBF (sub_FFF2AFBF) [Code_Near_Jump]
; ============================================================================

sub_FFF2AFDF:
  ; XREF IN: 0xFFF2A63B(Code_Near_Call)
  FFF2AFDF  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AFE5  EF23              mov.l   r2, r3
  FFF2AFE7  5B12              movu.b  r1, r2
  FFF2AFE9  59514C            movu.b  4Ch[r5], r1
  FFF2AFEC  5B33              movu.b  r3, r3
  FFF2AFEE  2ED1              bra.b   sub_FFF2AFBF  ; XREF OUT: 0xFFF2AFBF:sub_FFF2AFBF
