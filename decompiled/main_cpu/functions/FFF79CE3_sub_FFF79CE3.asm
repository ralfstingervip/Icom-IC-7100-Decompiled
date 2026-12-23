; ============================================================================
; Function: sub_FFF79CE3
; Address:  0xFFF79CE3 - 0xFFF79CED (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64C29 (sub_FFF64B25) [Code_Near_Call]
; ============================================================================

sub_FFF79CE3:
  ; XREF IN: 0xFFF64C29(Code_Near_Call)
  FFF79CE3  FB427B320100      mov.l   #byte_1327B, r4  ; XREF OUT: 0x0001327B:byte_1327B
  FFF79CE9  F84401            mov.b   #1, [r4]
  FFF79CEC  02                rts
