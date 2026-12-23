; ============================================================================
; Function: sub_FFF06DD6
; Address:  0xFFF06DD6 - 0xFFF06E2F (size=89 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF06CA0 (sub_FFF06C47) [Code_Near_Jump]
;   <- 0xFFF072C9 (sub_FFF070F8) [Code_Near_Call]
;   <- 0xFFF0C13D (isr_vec_117) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF05B8D (sub_FFF05B8D) [Code_Near_Call]
; ============================================================================

sub_FFF06DD6:
  ; XREF IN: 0xFFF06CA0(Code_Near_Jump), 0xFFF072C9(Code_Near_Call), 0xFFF0C13D(Code_Near_Call)
  FFF06DD6  7EA6              push.l  r6
  FFF06DD8  6040              sub     #4, sp
  FFF06DDA  FB6E508208        mov.l   #SCI2_BASE, r6  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF06DDF  3C6200            mov.b   #0, 2[r6]
  FFF06DE2  FB52388A0000      mov.l   #byte_8A38, r5  ; XREF OUT: 0x00008A38:byte_8A38
  FFF06DE8  5852              movu.b  [r5], r2
  FFF06DEA  6613              mov.l   #1, r3
  FFF06DEC  6621              mov.l   #2, r1
  FFF06DEE  059FEDFF          bsr.a   sub_FFF05B8D  ; XREF OUT: 0xFFF05B8D:sub_FFF05B8D
  FFF06DF2  3C6230            mov.b   #30h, 2[r6] ; '0'
  FFF06DF5  FD6A03            mvfc    psw, r3
  FFF06DF8  6604              mov.l   #0, r4
  FFF06DFA  7D03              btst    #10h, r3
  FFF06DFC  13                beq.s   loc_FFF06DFF  ; XREF OUT: 0xFFF06DFF:loc_FFF06DFF
  FFF06DFD  6614              mov.l   #1, r4
loc_FFF06DFF:
  ; XREF IN: 0xFFF06DFC(Code_Near_Jump)
  FFF06DFF  C304              mov.b   r4, 4+var_4[sp]
  FFF06E01  7FB8              clrpsw  i
loc_FFF06E03:
  ; XREF IN: 0xFFF06E08(Code_Near_Jump)
  FFF06E03  FD6A05            mvfc    psw, r5
  FFF06E06  7D05              btst    #10h, r5
  FFF06E08  21FB              bne.b   loc_FFF06E03  ; XREF OUT: 0xFFF06E03:loc_FFF06E03
  FFF06E0A  B165              movu.b  4[r6], r5
  FFF06E0C  FD74C538          tst     #38h, r5 ; '8'
  FFF06E10  2012              beq.b   loc_FFF06E22  ; XREF OUT: 0xFFF06E22:loc_FFF06E22
  FFF06E12  B165              movu.b  4[r6], r5
  FFF06E14  7625C700          and     #0C7h, r5
  FFF06E18  8165              mov.b   r5, 4[r6]
loc_FFF06E1A:
  ; XREF IN: 0xFFF06E20(Code_Near_Jump)
  FFF06E1A  B165              movu.b  4[r6], r5
  FFF06E1C  FD74C538          tst     #38h, r5 ; '8'
  FFF06E20  21FA              bne.b   loc_FFF06E1A  ; XREF OUT: 0xFFF06E1A:loc_FFF06E1A
loc_FFF06E22:
  ; XREF IN: 0xFFF06E10(Code_Near_Jump)
  FFF06E22  5805              movu.b  4+var_4[sp], r5
  FFF06E24  6105              cmp     #0, r5
  FFF06E26  13                beq.s   loc_FFF06E29  ; XREF OUT: 0xFFF06E29:loc_FFF06E29
  FFF06E27  7FA8              setpsw  i
loc_FFF06E29:
  ; XREF IN: 0xFFF06E26(Code_Near_Jump)
  FFF06E29  F16602            bset    #6, 2[r6].b
  FFF06E2C  3F6602            rtsd    #8, r6-r6
