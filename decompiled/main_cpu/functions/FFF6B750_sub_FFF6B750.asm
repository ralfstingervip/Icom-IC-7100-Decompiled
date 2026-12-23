; ============================================================================
; Function: sub_FFF6B750
; Address:  0xFFF6B750 - 0xFFF6B778 (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2F122 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF6B877 (sub_FFF6B843) [Code_Near_Call]
; ============================================================================

sub_FFF6B750:
  ; XREF IN: 0xFFF2F122(Code_Near_Call), 0xFFF6B877(Code_Near_Call)
  FFF6B750  5B23              movu.b  r2, r3
  FFF6B752  EF34              mov.l   r3, r4
  FFF6B754  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6B75A  76149400          mul     #94h, r4
  FFF6B75E  4B45              add     r4, r5
  FFF6B760  FB4200230000      mov.l   #byte_2300, r4  ; XREF OUT: 0x00002300:byte_2300
  FFF6B766  76139400          mul     #94h, r3
  FFF6B76A  F6570C01          btst    #7, 10Ch[r5].b
  FFF6B76E  FCDB52            scgeu.l r5
  FFF6B771  4B34              add     r3, r4
  FFF6B773  E314              mov.l   r4, [r1]
  FFF6B775  EF51              mov.l   r5, r1
  FFF6B777  02                rts
