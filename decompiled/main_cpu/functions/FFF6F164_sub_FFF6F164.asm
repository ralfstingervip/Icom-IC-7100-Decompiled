; ============================================================================
; Function: sub_FFF6F164
; Address:  0xFFF6F164 - 0xFFF6F173 (size=15 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6EEA4 (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EF0B (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6F184 (sub_FFF6F173) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF6F253 (sub_FFF6F253) [Code_Near_Call]
; ============================================================================

sub_FFF6F164:
  ; XREF IN: 0xFFF6EEA4(Code_Near_Call), 0xFFF6EF0B(Code_Near_Call), 0xFFF6F184(Code_Near_Jump)
  FFF6F164  6601              mov.l   #0, r1
  FFF6F166  39ED00            bsr.w   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
  FFF6F169  FB4284270100      mov.l   #byte_12784, r4  ; XREF OUT: 0x00012784:byte_12784
  FFF6F16F  F84400            mov.b   #0, [r4]
  FFF6F172  02                rts
