; ============================================================================
; Function: sub_FFF6D873
; Address:  0xFFF6D873 - 0xFFF6D881 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6D9ED (sub_FFF6D9D8) [Code_Near_Call]
; ============================================================================

sub_FFF6D873:
  ; XREF IN: 0xFFF6D9ED(Code_Near_Call)
  FFF6D873  FB5268250000      mov.l   #byte_2568, r5  ; XREF OUT: 0x00002568:byte_2568
  FFF6D879  F457              btst    #7, [r5].b
  FFF6D87B  FCDB52            scgeu.l r5
  FFF6D87E  EF51              mov.l   r5, r1
  FFF6D880  02                rts
