; ============================================================================
; Function: sub_277B7
; Address:  0x000277B7 - 0x000277BF (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0x00029FD3 (sub_29EAB) [Code_Near_Call]
;   <- 0x0002A006 (sub_29EAB) [Code_Near_Call]
; ============================================================================

sub_277B7:
  ; XREF IN: 0x00029FD3(Code_Near_Call), 0x0002A006(Code_Near_Call)
  000277B7  F70D00010046      add     #1, *AR0(#46h)
  000277BD  4804              ret
