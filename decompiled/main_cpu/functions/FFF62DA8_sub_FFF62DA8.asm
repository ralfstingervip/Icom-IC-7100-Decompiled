; ============================================================================
; Function: sub_FFF62DA8
; Address:  0xFFF62DA8 - 0xFFF62DB2 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64B5F (sub_FFF64B25) [Code_Near_Call]
; ============================================================================

sub_FFF62DA8:
  ; XREF IN: 0xFFF64B5F(Code_Near_Call)
  FFF62DA8  FB420C1A0100      mov.l   #byte_11A0C, r4  ; XREF OUT: 0x00011A0C:byte_11A0C
  FFF62DAE  F84400            mov.b   #0, [r4]
  FFF62DB1  02                rts
