; ============================================================================
; Function: sub_FFF54D60
; Address:  0xFFF54D60 - 0xFFF54D69 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF24DFB (sub_FFF24D59) [Code_Near_Call]
;   <- 0xFFF26117 (sub_FFF260D3) [Code_Near_Call]
; ============================================================================

sub_FFF54D60:
  ; XREF IN: 0xFFF24DFB(Code_Near_Call), 0xFFF26117(Code_Near_Call)
  FFF54D60  FB42E6F10000      mov.l   #byte_F1E6, r4  ; XREF OUT: 0x0000F1E6:byte_F1E6
  FFF54D66  5841              movu.b  [r4], r1
  FFF54D68  02                rts
