; ============================================================================
; Function: sub_FFF53DA1
; Address:  0xFFF53DA1 - 0xFFF53DAF (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DDFA (sub_FFF4DDEF) [Code_Near_Call]
; ============================================================================

sub_FFF53DA1:
  ; XREF IN: 0xFFF4DDFA(Code_Near_Call)
  FFF53DA1  FB42E5F10000      mov.l   #byte_F1E5, r4  ; XREF OUT: 0x0000F1E5:byte_F1E5
  FFF53DA7  5845              movu.b  [r4], r5
  FFF53DA9  6105              cmp     #0, r5
  FFF53DAB  FCDB11            scne.l  r1
  FFF53DAE  02                rts
