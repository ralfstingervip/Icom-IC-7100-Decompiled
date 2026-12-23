; ============================================================================
; Function: sub_FFF6FE3F
; Address:  0xFFF6FE3F - 0xFFF6FECE (size=143 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5F348 (sub_FFF5F2D9) [Code_Near_Call]
;   <- 0xFFF6FE28 (sub_FFF6FE16) [Code_Near_Jump]
; ============================================================================

sub_FFF6FE3F:
  ; XREF IN: 0xFFF5F348(Code_Near_Call), 0xFFF6FE28(Code_Near_Jump)
  FFF6FE3F  7EA6              push.l  r6
  FFF6FE41  6615              mov.l   #1, r5
  FFF6FE43  FB426C2B0000      mov.l   #byte_2B6C, r4  ; XREF OUT: 0x00002B6C:byte_2B6C
  FFF6FE49  E345              mov.l   r5, [r4]
  FFF6FE4B  FB42702B0000      mov.l   #byte_2B70, r4  ; XREF OUT: 0x00002B70:byte_2B70
  FFF6FE51  E345              mov.l   r5, [r4]
  FFF6FE53  6605              mov.l   #0, r5
  FFF6FE55  FB32502B0000      mov.l   #byte_2B50, r3  ; XREF OUT: 0x00002B50:byte_2B50
  FFF6FE5B  D335              mov.w   r5, [r3]
  FFF6FE5D  754640            mov.l   #40h, r6 ; '@'
  FFF6FE60  A0B5              mov.l   r5, 8[r3]
  FFF6FE62  FB56FF            mov.l   #-1, r5
  FFF6FE65  A03E              mov.l   r6, 4[r3]
  FFF6FE67  3C3C03            mov.b   #3, 0Ch[r3]
  FFF6FE6A  A135              mov.l   r5, 10h[r3]
  FFF6FE6C  3E3500            mov.l   #0, 14h[r3]
  FFF6FE6F  F9390C6060        mov.w   #6060h, 18h[r3]
  FFF6FE74  FB329B2B0100      mov.l   #byte_12B9B, r3  ; XREF OUT: 0x00012B9B:byte_12B9B
  FFF6FE7A  FB42B02B0000      mov.l   #byte_2BB0, r4  ; XREF OUT: 0x00002BB0:byte_2BB0
  FFF6FE80  F83400            mov.b   #0, [r3]
  FFF6FE83  E345              mov.l   r5, [r4]
  FFF6FE85  FB12A02A0000      mov.l   #byte_2AA0, r1  ; XREF OUT: 0x00002AA0:byte_2AA0
  FFF6FE8B  6683              mov.l   #8, r3
  FFF6FE8D  7542FF            mov.l   #-1, r2
  FFF6FE90  7F88              sstr.b
  FFF6FE92  FB12A82A0000      mov.l   #byte_2AA8, r1  ; XREF OUT: 0x00002AA8:byte_2AA8
  FFF6FE98  EF63              mov.l   r6, r3
  FFF6FE9A  7542FF            mov.l   #-1, r2
  FFF6FE9D  7F88              sstr.b
  FFF6FE9F  FB429C2B0100      mov.l   #byte_12B9C, r4  ; XREF OUT: 0x00012B9C:byte_12B9C
  FFF6FEA5  FB52B82B0000      mov.l   #byte_2BB8, r5  ; XREF OUT: 0x00002BB8:byte_2BB8
  FFF6FEAB  F84400            mov.b   #0, [r4]
  FFF6FEAE  F856FF            mov.l   #-1, [r5]
  FFF6FEB1  FB12E82A0000      mov.l   #byte_2AE8, r1  ; XREF OUT: 0x00002AE8:byte_2AE8
  FFF6FEB7  6683              mov.l   #8, r3
  FFF6FEB9  7542FF            mov.l   #-1, r2
  FFF6FEBC  7F88              sstr.b
  FFF6FEBE  FB12F02A0000      mov.l   #byte_2AF0, r1  ; XREF OUT: 0x00002AF0:byte_2AF0
  FFF6FEC4  EF63              mov.l   r6, r3
  FFF6FEC6  7542FF            mov.l   #-1, r2
  FFF6FEC9  7F88              sstr.b
  FFF6FECB  3F6601            rtsd    #4, r6-r6
