; ============================================================================
; Function: sub_FFF65FE5
; Address:  0xFFF65FE5 - 0xFFF65FF8 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF33D97 (sub_FFF33C9F) [Code_Near_Call]
; ============================================================================

sub_FFF65FE5:
  ; XREF IN: 0xFFF33D97(Code_Near_Call)
  FFF65FE5  6C43              shll    #4, r3
  FFF65FE7  E313              mov.l   r3, [r1]
  FFF65FE9  FB52801E0000      mov.l   #byte_1E80, r5  ; XREF OUT: 0x00001E80:byte_1E80
  FFF65FEF  A85D              mov.l   4[r5], r5
  FFF65FF1  7615A000          mul     #0A0h, r5
  FFF65FF5  E325              mov.l   r5, [r2]
  FFF65FF7  02                rts
