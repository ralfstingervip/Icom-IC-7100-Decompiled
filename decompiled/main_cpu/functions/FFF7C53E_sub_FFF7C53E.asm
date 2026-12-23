; ============================================================================
; Function: sub_FFF7C53E
; Address:  0xFFF7C53E - 0xFFF7C549 (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7B47F (sub_FFF7B389) [Code_Near_Call]
;   <- 0xFFF7B5E8 (sub_FFF7B4D3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7C462 (sub_FFF7C462) [Code_Near_Call]
; ============================================================================

sub_FFF7C53E:
  ; XREF IN: 0xFFF7B47F(Code_Near_Call), 0xFFF7B5E8(Code_Near_Call)
  FFF7C53E  3924FF            bsr.w   sub_FFF7C462  ; XREF OUT: 0xFFF7C462:sub_FFF7C462
  FFF7C541  FD70D200000080    xor     #80000000h, r2
  FFF7C548  02                rts
