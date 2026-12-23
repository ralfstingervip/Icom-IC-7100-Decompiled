; ============================================================================
; Function: sub_FFF24E5B
; Address:  0xFFF24E5B - 0xFFF24E64 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF24E94 (sub_FFF24E94) [Code_Near_Call]
;   <- 0xFFF54B90 (sub_FFF549D4) [Code_Near_Call]
; ============================================================================

sub_FFF24E5B:
  ; XREF IN: 0xFFF24E94(Code_Near_Call), 0xFFF54B90(Code_Near_Call)
  FFF24E5B  FB4202AF0000      mov.l   #byte_AF02, r4  ; XREF OUT: 0x0000AF02:byte_AF02
  FFF24E61  5841              movu.b  [r4], r1
  FFF24E63  02                rts
