; ============================================================================
; Function: sub_FFF40769
; Address:  0xFFF40769 - 0xFFF4077E (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18856 (sub_FFF1876A) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF409C9 (sub_FFF409C9) [Code_Near_Call]
;   -> 0xFFF406EF (sub_FFF406EF) [Code_Near_Call]
;   -> 0xFFF409E2 (sub_FFF409E2) [Code_Near_Call]
;   -> 0xFFF4068F (sub_FFF4068F) [Code_Near_Jump]
; ============================================================================

sub_FFF40769:
  ; XREF IN: 0xFFF18856(Code_Near_Call)
  FFF40769  5B11              movu.b  r1, r1
  FFF4076B  055E0200          bsr.a   sub_FFF409C9  ; XREF OUT: 0xFFF409C9:sub_FFF409C9
  FFF4076F  6101              cmp     #0, r1
  FFF40771  200C              beq.b   loc_FFF4077D  ; XREF OUT: 0xFFF4077D:loc_FFF4077D
  FFF40773  397CFF            bsr.w   sub_FFF406EF  ; XREF OUT: 0xFFF406EF:sub_FFF406EF
  FFF40776  056C0200          bsr.a   sub_FFF409E2  ; XREF OUT: 0xFFF409E2:sub_FFF409E2
  FFF4077A  3815FF            bra.w   sub_FFF4068F  ; XREF OUT: 0xFFF4068F:sub_FFF4068F
loc_FFF4077D:
  ; XREF IN: 0xFFF40771(Code_Near_Jump)
  FFF4077D  02                rts
