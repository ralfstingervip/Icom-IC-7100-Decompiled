; ============================================================================
; Function: sub_FFF6881E
; Address:  0xFFF6881E - 0xFFF68827 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF26FC4 (sub_FFF26F4D) [Code_Near_Call]
;   <- 0xFFF68B01 (sub_FFF68976) [Code_Near_Call]
; ============================================================================

sub_FFF6881E:
  ; XREF IN: 0xFFF26FC4(Code_Near_Call), 0xFFF68B01(Code_Near_Call)
  FFF6881E  FB42471C0100      mov.l   #byte_11C47, r4  ; XREF OUT: 0x00011C47:byte_11C47
  FFF68824  5841              movu.b  [r4], r1
  FFF68826  02                rts
