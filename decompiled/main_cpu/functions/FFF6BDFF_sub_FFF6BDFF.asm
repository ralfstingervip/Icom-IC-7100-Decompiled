; ============================================================================
; Function: sub_FFF6BDFF
; Address:  0xFFF6BDFF - 0xFFF6BE08 (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF33A9D (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF33AA7 (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF33AB5 (sub_FFF33A74) [Code_Near_Call]
; ============================================================================

sub_FFF6BDFF:
  ; XREF IN: 0xFFF33A9D(Code_Near_Call), 0xFFF33AA7(Code_Near_Call), 0xFFF33AB5(Code_Near_Call)
  FFF6BDFF  FB4280880000      mov.l   #byte_8880, r4  ; XREF OUT: 0x00008880:byte_8880
  FFF6BE05  BFC9              movu.w  3Eh[r4], r1
  FFF6BE07  02                rts
