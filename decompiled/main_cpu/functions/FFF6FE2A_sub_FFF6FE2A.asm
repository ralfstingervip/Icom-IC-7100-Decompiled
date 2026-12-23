; ============================================================================
; Function: sub_FFF6FE2A
; Address:  0xFFF6FE2A - 0xFFF6FE31 (size=7 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5ED17 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F299 (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF63650 (sub_FFF6357E) [Code_Near_Call]
; ============================================================================

sub_FFF6FE2A:
  ; XREF IN: 0xFFF5ED17(Code_Near_Call), 0xFFF5F299(Code_Near_Call), 0xFFF63650(Code_Near_Call)
  FFF6FE2A  FB126C2B0000      mov.l   #byte_2B6C, r1  ; XREF OUT: 0x00002B6C:byte_2B6C
  FFF6FE30  02                rts
