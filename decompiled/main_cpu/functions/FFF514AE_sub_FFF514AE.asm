; ============================================================================
; Function: sub_FFF514AE
; Address:  0xFFF514AE - 0xFFF514B7 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2B672 (sub_FFF2B535) [Code_Near_Call]
; ============================================================================

sub_FFF514AE:
  ; XREF IN: 0xFFF2B672(Code_Near_Call)
  FFF514AE  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF514B4  B241              movu.b  8[r4], r1
  FFF514B6  02                rts
