; ============================================================================
; Function: sub_FFF64428
; Address:  0xFFF64428 - 0xFFF64437 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF680F8 (sub_FFF680B6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF64428:
  ; XREF IN: 0xFFF680F8(Code_Near_Call)
  FFF64428  FB42AA160100      mov.l   #byte_116AA, r4  ; XREF OUT: 0x000116AA:byte_116AA
  FFF6442E  F84409            mov.b   #9, [r4]
  FFF64431  66C1              mov.l   #0Ch, r1
  FFF64433  041DC2F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
