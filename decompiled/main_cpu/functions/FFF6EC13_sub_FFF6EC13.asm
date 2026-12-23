; ============================================================================
; Function: sub_FFF6EC13
; Address:  0xFFF6EC13 - 0xFFF6EC68 (size=85 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5F344 (sub_FFF5F2D9) [Code_Near_Call]
;   <- 0xFFF6EC03 (sub_FFF6EBFA) [Code_Near_Jump]
; ============================================================================

sub_FFF6EC13:
  ; XREF IN: 0xFFF5F344(Code_Near_Call), 0xFFF6EC03(Code_Near_Jump)
  FFF6EC13  FB4254270000      mov.l   #byte_2754, r4  ; XREF OUT: 0x00002754:byte_2754
  FFF6EC19  F84601            mov.l   #1, [r4]
  FFF6EC1C  6605              mov.l   #0, r5
  FFF6EC1E  FB3238270000      mov.l   #byte_2738, r3  ; XREF OUT: 0x00002738:byte_2738
  FFF6EC24  FB46FF            mov.l   #-1, r4
  FFF6EC27  D335              mov.w   r5, [r3]
  FFF6EC29  3E3140            mov.l   #40h, 4[r3] ; '@'
  FFF6EC2C  A0B5              mov.l   r5, 8[r3]
  FFF6EC2E  3C3C03            mov.b   #3, 0Ch[r3]
  FFF6EC31  A134              mov.l   r4, 10h[r3]
  FFF6EC33  3E3500            mov.l   #0, 14h[r3]
  FFF6EC36  F9390C6060        mov.w   #6060h, 18h[r3]
  FFF6EC3B  FB327F270100      mov.l   #byte_1277F, r3  ; XREF OUT: 0x0001277F:byte_1277F
  FFF6EC41  FB5294270000      mov.l   #byte_2794, r5  ; XREF OUT: 0x00002794:byte_2794
  FFF6EC47  F83400            mov.b   #0, [r3]
  FFF6EC4A  E354              mov.l   r4, [r5]
  FFF6EC4C  FB12D0260000      mov.l   #byte_26D0, r1  ; XREF OUT: 0x000026D0:byte_26D0
  FFF6EC52  6683              mov.l   #8, r3
  FFF6EC54  7542FF            mov.l   #-1, r2
  FFF6EC57  7F88              sstr.b
  FFF6EC59  FB12D8260000      mov.l   #byte_26D8, r1  ; XREF OUT: 0x000026D8:byte_26D8
  FFF6EC5F  754340            mov.l   #40h, r3 ; '@'
  FFF6EC62  7542FF            mov.l   #-1, r2
  FFF6EC65  7F88              sstr.b
  FFF6EC67  02                rts
