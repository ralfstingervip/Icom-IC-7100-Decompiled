; ============================================================================
; Function: sub_FFF7724A
; Address:  0xFFF7724A - 0xFFF772ED (size=163 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF77368 (sub_FFF772ED) [Code_Near_Call]
;   <- 0xFFF77C99 (sub_FFF77C4C) [Code_Near_Call]
;   <- 0xFFF799B7 (sub_FFF798F3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76FC0 (sub_FFF76FC0) [Code_Near_Call]
; ============================================================================

sub_FFF7724A:
  ; XREF IN: 0xFFF77368(Code_Near_Call), 0xFFF77C99(Code_Near_Call), 0xFFF799B7(Code_Near_Call)
  FFF7724A  6E67              pushm   r6-r7
  FFF7724C  EF16              mov.l   r1, r6
  FFF7724E  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF77254  EC57              mov.l   [r5], r7
  FFF77256  396AFD            bsr.w   sub_FFF76FC0  ; XREF OUT: 0xFFF76FC0:sub_FFF76FC0
  FFF77259  F866FF            mov.l   #-1, [r6]
  FFF7725C  B965              movu.w  8[r6], r5
  FFF7725E  6435              and     #3, r5
  FFF77260  9165              mov.w   r5, 8[r6]
  FFF77262  AAED              mov.l   2Ch[r6], r5
  FFF77264  6105              cmp     #0, r5
  FFF77266  2021              beq.b   loc_FFF77287  ; XREF OUT: 0xFFF77287:loc_FFF77287
  FFF77268  AA6C              mov.l   24h[r6], r4
  FFF7726A  AAE5              mov.l   28h[r6], r5
  FFF7726C  6104              cmp     #0, r4
  FFF7726E  17                beq.s   loc_FFF77275  ; XREF OUT: 0xFFF77275:loc_FFF77275
  FFF7726F  A2C5              mov.l   r5, 28h[r4]
  FFF77271  AA6C              mov.l   24h[r6], r4
  FFF77273  AAE5              mov.l   28h[r6], r5
loc_FFF77275:
  ; XREF IN: 0xFFF7726E(Code_Near_Jump)
  FFF77275  6105              cmp     #0, r5
  FFF77277  14                beq.s   loc_FFF7727B  ; XREF OUT: 0xFFF7727B:loc_FFF7727B
  FFF77278  A25C              mov.l   r4, 24h[r5]
  FFF7727A  0D                bra.s   loc_FFF7727F  ; XREF OUT: 0xFFF7727F:loc_FFF7727F
loc_FFF7727B:
  ; XREF IN: 0xFFF77277(Code_Near_Jump)
  FFF7727B  AAED              mov.l   2Ch[r6], r5
  FFF7727D  E354              mov.l   r4, [r5]
loc_FFF7727F:
  ; XREF IN: 0xFFF7727A(Code_Near_Jump)
  FFF7727F  6605              mov.l   #0, r5
  FFF77281  A26D              mov.l   r5, 24h[r6]
  FFF77283  A2E5              mov.l   r5, 28h[r6]
  FFF77285  A2ED              mov.l   r5, 2Ch[r6]
loc_FFF77287:
  ; XREF IN: 0xFFF77266(Code_Near_Jump)
  FFF77287  B965              movu.w  8[r6], r5
  FFF77289  A9EC              mov.l   1Ch[r6], r4
  FFF7728B  AA63              mov.l   20h[r6], r3
  FFF7728D  7C05              btst    #0, r5
  FFF7728F  202A              beq.b   loc_FFF772B9  ; XREF OUT: 0xFFF772B9:loc_FFF772B9
  FFF77291  6104              cmp     #0, r4
  FFF77293  14                beq.s   loc_FFF77297  ; XREF OUT: 0xFFF77297:loc_FFF77297
  FFF77294  A243              mov.l   r3, 20h[r4]
  FFF77296  0B                bra.s   loc_FFF77299  ; XREF OUT: 0xFFF77299:loc_FFF77299
loc_FFF77297:
  ; XREF IN: 0xFFF77293(Code_Near_Jump)
  FFF77297  A2F3              mov.l   r3, 28h[r7]
loc_FFF77299:
  ; XREF IN: 0xFFF77296(Code_Near_Jump)
  FFF77299  AA65              mov.l   20h[r6], r5
  FFF7729B  A9EC              mov.l   1Ch[r6], r4
  FFF7729D  6105              cmp     #0, r5
  FFF7729F  14                beq.s   loc_FFF772A3  ; XREF OUT: 0xFFF772A3:loc_FFF772A3
  FFF772A0  A1DC              mov.l   r4, 1Ch[r5]
  FFF772A2  0B                bra.s   loc_FFF772A5  ; XREF OUT: 0xFFF772A5:loc_FFF772A5
loc_FFF772A3:
  ; XREF IN: 0xFFF7729F(Code_Near_Jump)
  FFF772A3  A27C              mov.l   r4, 24h[r7]
loc_FFF772A5:
  ; XREF IN: 0xFFF772A2(Code_Near_Jump)
  FFF772A5  6605              mov.l   #0, r5
  FFF772A7  A265              mov.l   r5, 20h[r6]
  FFF772A9  A1ED              mov.l   r5, 1Ch[r6]
  FFF772AB  E5760A08          mov.l   28h[r7], 20h[r6]
  FFF772AF  A2F6              mov.l   r6, 28h[r7]
  FFF772B1  AA65              mov.l   20h[r6], r5
  FFF772B3  6105              cmp     #0, r5
  FFF772B5  212E              bne.b   loc_FFF772E3  ; XREF OUT: 0xFFF772E3:loc_FFF772E3
  FFF772B7  2E31              bra.b   loc_FFF772E8  ; XREF OUT: 0xFFF772E8:loc_FFF772E8
loc_FFF772B9:
  ; XREF IN: 0xFFF7728F(Code_Near_Jump)
  FFF772B9  6104              cmp     #0, r4
  FFF772BB  14                beq.s   loc_FFF772BF  ; XREF OUT: 0xFFF772BF:loc_FFF772BF
  FFF772BC  A243              mov.l   r3, 20h[r4]
  FFF772BE  0B                bra.s   loc_FFF772C1  ; XREF OUT: 0xFFF772C1:loc_FFF772C1
loc_FFF772BF:
  ; XREF IN: 0xFFF772BB(Code_Near_Jump)
  FFF772BF  A273              mov.l   r3, 20h[r7]
loc_FFF772C1:
  ; XREF IN: 0xFFF772BE(Code_Near_Jump)
  FFF772C1  AA65              mov.l   20h[r6], r5
  FFF772C3  A9EC              mov.l   1Ch[r6], r4
  FFF772C5  6105              cmp     #0, r5
  FFF772C7  14                beq.s   loc_FFF772CB  ; XREF OUT: 0xFFF772CB:loc_FFF772CB
  FFF772C8  A1DC              mov.l   r4, 1Ch[r5]
  FFF772CA  0B                bra.s   loc_FFF772CD  ; XREF OUT: 0xFFF772CD:loc_FFF772CD
loc_FFF772CB:
  ; XREF IN: 0xFFF772C7(Code_Near_Jump)
  FFF772CB  A1FC              mov.l   r4, 1Ch[r7]
loc_FFF772CD:
  ; XREF IN: 0xFFF772CA(Code_Near_Jump)
  FFF772CD  6605              mov.l   #0, r5
  FFF772CF  A265              mov.l   r5, 20h[r6]
  FFF772D1  A1ED              mov.l   r5, 1Ch[r6]
  FFF772D3  E5760808          mov.l   20h[r7], 20h[r6]
  FFF772D7  A276              mov.l   r6, 20h[r7]
  FFF772D9  AA65              mov.l   20h[r6], r5
  FFF772DB  6105              cmp     #0, r5
  FFF772DD  1E                bne.s   loc_FFF772E3  ; XREF OUT: 0xFFF772E3:loc_FFF772E3
  FFF772DE  A1FE              mov.l   r6, 1Ch[r7]
  FFF772E0  3F6702            rtsd    #8, r6-r7
loc_FFF772E3:
  ; XREF IN: 0xFFF772B5(Code_Near_Jump), 0xFFF772DD(Code_Near_Jump)
  FFF772E3  A1DE              mov.l   r6, 1Ch[r5]
  FFF772E5  3F6702            rtsd    #8, r6-r7
loc_FFF772E8:
  ; XREF IN: 0xFFF772B7(Code_Near_Jump)
  FFF772E8  A27E              mov.l   r6, 24h[r7]
  FFF772EA  3F6702            rtsd    #8, r6-r7
