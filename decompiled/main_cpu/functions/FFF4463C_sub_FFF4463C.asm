; ============================================================================
; Function: sub_FFF4463C
; Address:  0xFFF4463C - 0xFFF44643 (size=7 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF44685 (sub_FFF44643) [Code_Near_Jump]
;   <- 0xFFF4EA3D (sub_FFF4E93D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF445D2 (sub_FFF445D2) [Code_Near_Call]
;   -> 0xFFF445C9 (sub_FFF445C9) [Code_Near_Jump]
; ============================================================================

sub_FFF4463C:
  ; XREF IN: 0xFFF44685(Code_Near_Jump), 0xFFF4EA3D(Code_Near_Call)
  FFF4463C  6601              mov.l   #0, r1
  FFF4463E  3994FF            bsr.w   sub_FFF445D2  ; XREF OUT: 0xFFF445D2:sub_FFF445D2
  FFF44641  2E88              bra.b   sub_FFF445C9  ; XREF OUT: 0xFFF445C9:sub_FFF445C9
