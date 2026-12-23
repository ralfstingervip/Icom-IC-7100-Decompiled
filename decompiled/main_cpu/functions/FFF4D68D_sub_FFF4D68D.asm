; ============================================================================
; Function: sub_FFF4D68D
; Address:  0xFFF4D68D - 0xFFF4D69D (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26357 (sub_FFF261D8) [Code_Near_Call]
; ============================================================================

sub_FFF4D68D:
  ; XREF IN: 0xFFF26357(Code_Near_Call)
  FFF4D68D  FB42D6E60000      mov.l   #byte_E6D6, r4  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4D693  5845              movu.b  [r4], r5
  FFF4D695  6611              mov.l   #1, r1
  FFF4D697  6105              cmp     #0, r5
  FFF4D699  13                beq.s   loc_FFF4D69C  ; XREF OUT: 0xFFF4D69C:loc_FFF4D69C
  FFF4D69A  6621              mov.l   #2, r1
loc_FFF4D69C:
  ; XREF IN: 0xFFF4D699(Code_Near_Jump)
  FFF4D69C  02                rts
