; ============================================================================
; Function: sub_FFF64542
; Address:  0xFFF64542 - 0xFFF64551 (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6803F (sub_FFF67B96) [Code_Near_Call]
;   <- 0xFFF68170 (sub_FFF680B6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF64542:
  ; XREF IN: 0xFFF6803F(Code_Near_Call), 0xFFF68170(Code_Near_Call)
  FFF64542  FB42AA160100      mov.l   #byte_116AA, r4  ; XREF OUT: 0x000116AA:byte_116AA
  FFF64548  F84404            mov.b   #4, [r4]
  FFF6454B  66C1              mov.l   #0Ch, r1
  FFF6454D  0403C1F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
