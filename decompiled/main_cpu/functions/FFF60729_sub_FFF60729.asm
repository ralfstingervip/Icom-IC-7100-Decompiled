; ============================================================================
; Function: sub_FFF60729
; Address:  0xFFF60729 - 0xFFF60775 (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60D39 (sub_FFF60775) [Code_Near_Call]
; ============================================================================

sub_FFF60729:
  ; XREF IN: 0xFFF60D39(Code_Near_Call)
  FFF60729  5825              movu.b  [r2], r5
  FFF6072B  6145              cmp     #4, r5
  FFF6072D  2018              beq.b   loc_FFF60745  ; XREF OUT: 0xFFF60745:loc_FFF60745
  FFF6072F  6115              cmp     #1, r5
  FFF60731  2014              beq.b   loc_FFF60745  ; XREF OUT: 0xFFF60745:loc_FFF60745
  FFF60733  6135              cmp     #3, r5
  FFF60735  2010              beq.b   loc_FFF60745  ; XREF OUT: 0xFFF60745:loc_FFF60745
  FFF60737  6155              cmp     #5, r5
  FFF60739  200C              beq.b   loc_FFF60745  ; XREF OUT: 0xFFF60745:loc_FFF60745
  FFF6073B  6165              cmp     #6, r5
  FFF6073D  10                beq.s   loc_FFF60745  ; XREF OUT: 0xFFF60745:loc_FFF60745
  FFF6073E  6185              cmp     #8, r5
  FFF60740  15                beq.s   loc_FFF60745  ; XREF OUT: 0xFFF60745:loc_FFF60745
  FFF60741  6175              cmp     #7, r5
  FFF60743  2131              bne.b   loc_FFF60774  ; XREF OUT: 0xFFF60774:loc_FFF60774
loc_FFF60745:
  ; XREF IN: 0xFFF6072D(Code_Near_Jump), 0xFFF60731(Code_Near_Jump), 0xFFF60735(Code_Near_Jump), 0xFFF60739(Code_Near_Jump), 0xFFF6073D(Code_Near_Jump), 0xFFF60740(Code_Near_Jump)
  FFF60745  5845              movu.b  [r4], r5
  FFF60747  6105              cmp     #0, r5
  FFF60749  1D                bne.s   loc_FFF6074E  ; XREF OUT: 0xFFF6074E:loc_FFF6074E
  FFF6074A  E511090A          mov.l   24h[r1], 28h[r1]
loc_FFF6074E:
  ; XREF IN: 0xFFF60749(Code_Near_Jump)
  FFF6074E  F9142C00          mov.b   #0, 2Ch[r1]
  FFF60752  AA1D              mov.l   24h[r1], r5
  FFF60754  755540            cmp     #40h, r5 ; '@'
  FFF60757  2205              bgeu.b  loc_FFF6075C  ; XREF OUT: 0xFFF6075C:loc_FFF6075C
  FFF60759  3E1940            mov.l   #40h, 24h[r1] ; '@'
loc_FFF6075C:
  ; XREF IN: 0xFFF60757(Code_Near_Jump)
  FFF6075C  5825              movu.b  [r2], r5
  FFF6075E  6115              cmp     #1, r5
  FFF60760  2114              bne.b   loc_FFF60774  ; XREF OUT: 0xFFF60774:loc_FFF60774
  FFF60762  5835              movu.b  [r3], r5
  FFF60764  6115              cmp     #1, r5
  FFF60766  210E              bne.b   loc_FFF60774  ; XREF OUT: 0xFFF60774:loc_FFF60774
  FFF60768  A80C              mov.l   arg_0[sp], r4
  FFF6076A  5845              movu.b  [r4], r5
  FFF6076C  FB42A7160100      mov.l   #byte_116A7, r4  ; XREF OUT: 0x000116A7:byte_116A7
  FFF60772  C345              mov.b   r5, [r4]
loc_FFF60774:
  ; XREF IN: 0xFFF60743(Code_Near_Jump), 0xFFF60760(Code_Near_Jump), 0xFFF60766(Code_Near_Jump)
  FFF60774  02                rts
