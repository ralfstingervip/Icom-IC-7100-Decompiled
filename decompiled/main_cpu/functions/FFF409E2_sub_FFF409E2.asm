; ============================================================================
; Function: sub_FFF409E2
; Address:  0xFFF409E2 - 0xFFF409FE (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40776 (sub_FFF40769) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF407F8 (sub_FFF407F8) [Code_Near_Call]
; ============================================================================

sub_FFF409E2:
  ; XREF IN: 0xFFF40776(Code_Near_Call)
  FFF409E2  FB52340A0000      mov.l   #byte_A34, r5  ; XREF OUT: 0x00000A34:byte_A34
  FFF409E8  F9545503          mov.b   #3, 55h[r5]
  FFF409EC  F954530A          mov.b   #0Ah, 53h[r5]
  FFF409F0  F959270E0E        mov.w   #0E0Eh, 4Eh[r5]
  FFF409F5  3903FE            bsr.w   sub_FFF407F8  ; XREF OUT: 0xFFF407F8:sub_FFF407F8
  FFF409F8  FB1E10A400        mov.l   #byte_A410, r1  ; XREF OUT: 0x0000A410:byte_A410
  FFF409FD  02                rts
