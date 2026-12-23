; ============================================================================
; Function: sub_FFF79AA1
; Address:  0xFFF79AA1 - 0xFFF79AF7 (size=86 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF790A0 (sub_FFF790A0) [Code_Near_Call]
; ============================================================================

sub_FFF79AA1:
  FFF79AA1  7EA6              push.l  r6
  FFF79AA3  7100CC            add     #-34h, sp, sp
  FFF79AA6  EF26              mov.l   r2, r6
  FFF79AA8  EF02              mov.l   sp, r2
  FFF79AAA  05F6F5FF          bsr.a   sub_FFF790A0  ; XREF OUT: 0xFFF790A0:sub_FFF790A0
  FFF79AAE  6101              cmp     #0, r1
  FFF79AB0  2144              bne.b   loc_FFF79AF4  ; XREF OUT: 0xFFF79AF4:loc_FFF79AF4
  FFF79AB2  E006              mov.l   34h+var_34[sp], [r6]
  FFF79AB4  E40606            mov.l   34h+var_34[sp], 18h[r6]
  FFF79AB7  E5060101          mov.l   34h+var_30[sp], 4[r6]
  FFF79ABB  A904              mov.l   34h+var_24[sp], r4
  FFF79ABD  A0E4              mov.l   r4, 8[r6]
  FFF79ABF  B385              movu.b  34h+var_26[sp], r5
  FFF79AC1  6115              cmp     #1, r5
  FFF79AC3  11                beq.s   loc_FFF79ACC  ; XREF OUT: 0xFFF79ACC:loc_FFF79ACC
  FFF79AC4  6125              cmp     #2, r5
  FFF79AC6  11                beq.s   loc_FFF79ACF  ; XREF OUT: 0xFFF79ACF:loc_FFF79ACF
  FFF79AC7  6135              cmp     #3, r5
  FFF79AC9  11                beq.s   loc_FFF79AD2  ; XREF OUT: 0xFFF79AD2:loc_FFF79AD2
  FFF79ACA  2E0F              bra.b   loc_FFF79AD9  ; XREF OUT: 0xFFF79AD9:loc_FFF79AD9
loc_FFF79ACC:
  ; XREF IN: 0xFFF79AC3(Code_Near_Jump)
  FFF79ACC  78F4              bset    #0Fh, r4
  FFF79ACE  09                bra.s   loc_FFF79AD7  ; XREF OUT: 0xFFF79AD7:loc_FFF79AD7
loc_FFF79ACF:
  ; XREF IN: 0xFFF79AC6(Code_Near_Jump)
  FFF79ACF  78E4              bset    #0Eh, r4
  FFF79AD1  0E                bra.s   loc_FFF79AD7  ; XREF OUT: 0xFFF79AD7:loc_FFF79AD7
loc_FFF79AD2:
  ; XREF IN: 0xFFF79AC9(Code_Near_Jump)
  FFF79AD2  773400A000        or      #0A000h, r4
loc_FFF79AD7:
  ; XREF IN: 0xFFF79ACE(Code_Near_Jump), 0xFFF79AD1(Code_Near_Jump)
  FFF79AD7  A0E4              mov.l   r4, 8[r6]
loc_FFF79AD9:
  ; XREF IN: 0xFFF79ACA(Code_Near_Jump)
  FFF79AD9  3E6301            mov.l   #1, 0Ch[r6]
  FFF79ADC  3E6400            mov.l   #0, 10h[r6]
  FFF79ADF  3E6500            mov.l   #0, 14h[r6]
  FFF79AE2  E5060807          mov.l   34h+var_14[sp], 1Ch[r6]
  FFF79AE6  E5060708          mov.l   34h+var_18[sp], 20h[r6]
  FFF79AEA  E5060609          mov.l   34h+var_1C[sp], 24h[r6]
  FFF79AEE  E506050A          mov.l   34h+var_20[sp], 28h[r6]
  FFF79AF2  6601              mov.l   #0, r1
loc_FFF79AF4:
  ; XREF IN: 0xFFF79AB0(Code_Near_Jump)
  FFF79AF4  3F660E            rtsd    #38h, r6-r6
