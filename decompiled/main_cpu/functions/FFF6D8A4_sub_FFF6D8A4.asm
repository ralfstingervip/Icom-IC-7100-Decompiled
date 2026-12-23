; ============================================================================
; Function: sub_FFF6D8A4
; Address:  0xFFF6D8A4 - 0xFFF6D8F9 (size=85 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5F340 (sub_FFF5F2D9) [Code_Near_Call]
;   <- 0xFFF6D894 (sub_FFF6D88B) [Code_Near_Jump]
; ============================================================================

sub_FFF6D8A4:
  ; XREF IN: 0xFFF5F340(Code_Near_Call), 0xFFF6D894(Code_Near_Jump)
  FFF6D8A4  FB421C260000      mov.l   #byte_261C, r4  ; XREF OUT: 0x0000261C:byte_261C
  FFF6D8AA  F84601            mov.l   #1, [r4]
  FFF6D8AD  6605              mov.l   #0, r5
  FFF6D8AF  FB3200260000      mov.l   #byte_2600, r3  ; XREF OUT: 0x00002600:byte_2600
  FFF6D8B5  FB46FF            mov.l   #-1, r4
  FFF6D8B8  D335              mov.w   r5, [r3]
  FFF6D8BA  3E3140            mov.l   #40h, 4[r3] ; '@'
  FFF6D8BD  A0B5              mov.l   r5, 8[r3]
  FFF6D8BF  3C3C03            mov.b   #3, 0Ch[r3]
  FFF6D8C2  A134              mov.l   r4, 10h[r3]
  FFF6D8C4  3E3500            mov.l   #0, 14h[r3]
  FFF6D8C7  F9390C6060        mov.w   #6060h, 18h[r3]
  FFF6D8CC  FB32B9200100      mov.l   #byte_120B9, r3  ; XREF OUT: 0x000120B9:byte_120B9
  FFF6D8D2  FB525C260000      mov.l   #byte_265C, r5  ; XREF OUT: 0x0000265C:byte_265C
  FFF6D8D8  F83400            mov.b   #0, [r3]
  FFF6D8DB  E354              mov.l   r4, [r5]
  FFF6D8DD  FB1298250000      mov.l   #byte_2598, r1  ; XREF OUT: 0x00002598:byte_2598
  FFF6D8E3  6683              mov.l   #8, r3
  FFF6D8E5  7542FF            mov.l   #-1, r2
  FFF6D8E8  7F88              sstr.b
  FFF6D8EA  FB12A0250000      mov.l   #byte_25A0, r1  ; XREF OUT: 0x000025A0:byte_25A0
  FFF6D8F0  754340            mov.l   #40h, r3 ; '@'
  FFF6D8F3  7542FF            mov.l   #-1, r2
  FFF6D8F6  7F88              sstr.b
  FFF6D8F8  02                rts
