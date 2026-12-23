; ============================================================================
; Function: sub_FFF396A3
; Address:  0xFFF396A3 - 0xFFF396AC (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF264F8 (sub_FFF2649D) [Code_Near_Call]
; ============================================================================

sub_FFF396A3:
  ; XREF IN: 0xFFF264F8(Code_Near_Call)
  FFF396A3  FB420FD90000      mov.l   #byte_D90F, r4  ; XREF OUT: 0x0000D90F:byte_D90F
  FFF396A9  5841              movu.b  [r4], r1
  FFF396AB  02                rts
