; ============================================================================
; Function: sub_FFF4B353
; Address:  0xFFF4B353 - 0xFFF4B361 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B64B (sub_FFF3B63F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Jump]
; ============================================================================

sub_FFF4B353:
  ; XREF IN: 0xFFF3B64B(Code_Near_Call)
  FFF4B353  6601              mov.l   #0, r1
  FFF4B355  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B35B  80C1              mov.b   r1, 2[r4]
  FFF4B35D  04FCD3FD          bra.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
