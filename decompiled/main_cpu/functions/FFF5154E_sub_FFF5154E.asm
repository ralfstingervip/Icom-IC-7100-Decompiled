; ============================================================================
; Function: sub_FFF5154E
; Address:  0xFFF5154E - 0xFFF51590 (size=66 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2DCFC (sub_FFF2DCFC) [Code_Near_Call]
;   -> 0xFFF591FD (sub_FFF591FD) [Code_Near_Call]
; ============================================================================

sub_FFF5154E:
  ; XREF IN: 0xFFF51663(Data_Offset)
  FFF5154E  6E67              pushm   r6-r7
  FFF51550  6040              sub     #4, sp
  FFF51552  F84404            mov.b   #4, [r4]
  FFF51555  5815              movu.b  [r1], r5
  FFF51557  EF47              mov.l   r4, r7
  FFF51559  EF1F              mov.l   r1, r15
  FFF5155B  6606              mov.l   #0, r6
  FFF5155D  755520            cmp     #20h, r5 ; ' '
  FFF51560  12                beq.s   loc_FFF5156A  ; XREF OUT: 0xFFF5156A:loc_FFF5156A
  FFF51561  6125              cmp     #2, r5
  FFF51563  2907              blt.b   loc_FFF5156A  ; XREF OUT: 0xFFF5156A:loc_FFF5156A
  FFF51565  F806FF            mov.l   #-1, 4+var_4[sp]
  FFF51568  2E1E              bra.b   loc_FFF51586  ; XREF OUT: 0xFFF51586:loc_FFF51586
loc_FFF5156A:
  ; XREF IN: 0xFFF51560(Code_Near_Jump), 0xFFF51563(Code_Near_Jump)
  FFF5156A  EF01              mov.l   sp, r1
  FFF5156C  6613              mov.l   #1, r3
  FFF5156E  EFF2              mov.l   r15, r2
  FFF51570  058CC7FD          bsr.a   sub_FFF2DCFC  ; XREF OUT: 0xFFF2DCFC:sub_FFF2DCFC
  FFF51574  EC01              mov.l   4+var_4[sp], r1
  FFF51576  7501FF            cmp     #-1, r1
  FFF51579  200D              beq.b   loc_FFF51586  ; XREF OUT: 0xFFF51586:loc_FFF51586
  FFF5157B  6101              cmp     #0, r1
  FFF5157D  200E              beq.b   loc_FFF5158B  ; XREF OUT: 0xFFF5158B:loc_FFF5158B
  FFF5157F  057E7C00          bsr.a   sub_FFF591FD  ; XREF OUT: 0xFFF591FD:sub_FFF591FD
  FFF51583  6101              cmp     #0, r1
  FFF51585  1E                bne.s   loc_FFF5158B  ; XREF OUT: 0xFFF5158B:loc_FFF5158B
loc_FFF51586:
  ; XREF IN: 0xFFF51568(Code_Near_Jump), 0xFFF51579(Code_Near_Jump)
  FFF51586  6616              mov.l   #1, r6
  FFF51588  F87402            mov.b   #2, [r7]
loc_FFF5158B:
  ; XREF IN: 0xFFF5157D(Code_Near_Jump), 0xFFF51585(Code_Near_Jump)
  FFF5158B  EF61              mov.l   r6, r1
  FFF5158D  3F6703            rtsd    #0Ch, r6-r7
