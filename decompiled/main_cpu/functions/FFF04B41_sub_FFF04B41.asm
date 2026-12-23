; ============================================================================
; Function: sub_FFF04B41
; Address:  0xFFF04B41 - 0xFFF04B4A (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF284A3 (sub_FFF2842B) [Code_Near_Call]
; ============================================================================

sub_FFF04B41:
  ; XREF IN: 0xFFF284A3(Code_Near_Call)
  FFF04B41  FB42202C0000      mov.l   #byte_2C20, r4  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04B47  B049              movu.b  1[r4], r1
  FFF04B49  02                rts
