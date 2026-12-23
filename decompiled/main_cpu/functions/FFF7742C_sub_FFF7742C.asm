; ============================================================================
; Function: sub_FFF7742C
; Address:  0xFFF7742C - 0xFFF77464 (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7257C (sub_FFF7254A) [Code_Near_Call]
;   <- 0xFFF725E9 (sub_FFF725A8) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF77733 (sub_FFF77733) [Code_Near_Call]
;   -> 0xFFF76EA5 (sub_FFF76EA5) [Code_Near_Call]
; ============================================================================

sub_FFF7742C:
  ; XREF IN: 0xFFF7257C(Code_Near_Call), 0xFFF725E9(Code_Near_Call)
  FFF7742C  6E67              pushm   r6-r7
  FFF7742E  6040              sub     #4, sp
  FFF77430  EF27              mov.l   r2, r7
  FFF77432  EF16              mov.l   r1, r6
loc_FFF77434:
  ; XREF IN: 0xFFF77453(Code_Near_Jump)
  FFF77434  6603              mov.l   #0, r3
  FFF77436  EF61              mov.l   r6, r1
  FFF77438  EF72              mov.l   r7, r2
  FFF7743A  EF04              mov.l   sp, r4
  FFF7743C  39F702            bsr.w   sub_FFF77733  ; XREF OUT: 0xFFF77733:sub_FFF77733
  FFF7743F  6101              cmp     #0, r1
  FFF77441  201E              beq.b   loc_FFF7745F  ; XREF OUT: 0xFFF7745F:loc_FFF7745F
  FFF77443  B8E5              movu.w  4[r6], r5
  FFF77445  7CB5              btst    #0Bh, r5
  FFF77447  200E              beq.b   loc_FFF77455  ; XREF OUT: 0xFFF77455:loc_FFF77455
  FFF77449  78F5              bset    #0Fh, r5
  FFF7744B  90E5              mov.w   r5, 4[r6]
  FFF7744D  71617C            add     #7Ch, r6, r1 ; '|'
  FFF77450  3955FA            bsr.w   sub_FFF76EA5  ; XREF OUT: 0xFFF76EA5:sub_FFF76EA5
  FFF77453  2EE1              bra.b   loc_FFF77434  ; XREF OUT: 0xFFF77434:loc_FFF77434
loc_FFF77455:
  ; XREF IN: 0xFFF77447(Code_Near_Jump)
  FFF77455  A7EF              mov.l   r7, 7Ch[r6]
  FFF77457  F16304            bset    #3, 4[r6].b
  FFF7745A  6601              mov.l   #0, r1
  FFF7745C  3F6703            rtsd    #0Ch, r6-r7
loc_FFF7745F:
  ; XREF IN: 0xFFF77441(Code_Near_Jump)
  FFF7745F  EC01              mov.l   4+var_4[sp], r1
  FFF77461  3F6703            rtsd    #0Ch, r6-r7
