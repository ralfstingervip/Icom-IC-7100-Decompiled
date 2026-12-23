; ============================================================================
; Function: sub_FFF0C168
; Address:  0xFFF0C168 - 0xFFF0C17D (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1CE78 (sub_FFF1CD23) [Code_Near_Call]
; ============================================================================

sub_FFF0C168:
  ; XREF IN: 0xFFF1CE78(Code_Near_Call)
  FFF0C168  FB423B8A0000      mov.l   #byte_8A3B, r4  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0C16E  F445              btst    #5, [r4].b
  FFF0C170  FCDB52            scgeu.l r5
  FFF0C173  EF51              mov.l   r5, r1
  FFF0C175  F443              btst    #3, [r4].b
  FFF0C177  FCDB52            scgeu.l r5
  FFF0C17A  5751              or      r5, r1
  FFF0C17C  02                rts
