; ============================================================================
; Function: sub_FFFFC1AF
; Address:  0xFFFFC1AF - 0xFFFFC226 (size=119 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF06251 (sub_FFF06241) [Code_Near_Call]
;   <- 0xFFFFC407 (sub_FFFFC3CB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFFFC14C (sub_FFFFC14C) [Code_Near_Call]
; ============================================================================

sub_FFFFC1AF:
  ; XREF IN: 0xFFF06251(Code_Near_Call), 0xFFFFC407(Code_Near_Call)
  FFFFC1AF  7100EC            add     #-14h, sp, sp
  FFFFC1B2  E301              mov.l   r1, 14h+var_14[sp]
  FFFFC1B4  F90E0180841E      mov.l   #1E8480h, 14h+var_10[sp]
  FFFFC1BA  3C0801            mov.b   #1, 14h+var_C[sp]
  FFFFC1BD  2E5F              bra.b   loc_FFFFC21C  ; XREF OUT: 0xFFFFC21C:loc_FFFFC21C
loc_FFFFC1BF:
  ; XREF IN: 0xFFFFC220(Code_Near_Jump)
  FFFFC1BF  FB2E508208        mov.l   #SCI2_BASE, r2  ; XREF OUT: 0x00088250:SCI2_BASE
  FFFFC1C4  B124              movu.b  4[r2], r4
  FFFFC1C6  6015              sub     #1, r5
  FFFFC1C8  A00D              mov.l   r5, 14h+var_10[sp]
  FFFFC1CA  8304              mov.b   r4, 14h+var_8[sp]
  FFFFC1CC  FD74C478          tst     #78h, r4 ; 'x'
  FFFFC1D0  2047              beq.b   loc_FFFFC217  ; XREF OUT: 0xFFFFC217:loc_FFFFC217
  FFFFC1D2  FD74C460          tst     #60h, r4 ; '`'
  FFFFC1D6  200D              beq.b   loc_FFFFC1E3  ; XREF OUT: 0xFFFFC1E3:loc_FFFFC1E3
  FFFFC1D8  B12D              movu.b  5[r2], r5
  FFFFC1DA  EC01              mov.l   14h+var_14[sp], r1
  FFFFC1DC  3C0800            mov.b   #0, 14h+var_C[sp]
  FFFFC1DF  C315              mov.b   r5, [r1]
  FFFFC1E1  2E41              bra.b   loc_FFFFC222  ; XREF OUT: 0xFFFFC222:loc_FFFFC222
loc_FFFFC1E3:
  ; XREF IN: 0xFFFFC1D6(Code_Near_Jump)
  FFFFC1E3  FD6A03            mvfc    psw, r3
  FFFFC1E6  6604              mov.l   #0, r4
  FFFFC1E8  7D03              btst    #10h, r3
  FFFFC1EA  13                beq.s   loc_FFFFC1ED  ; XREF OUT: 0xFFFFC1ED:loc_FFFFC1ED
  FFFFC1EB  6614              mov.l   #1, r4
loc_FFFFC1ED:
  ; XREF IN: 0xFFFFC1EA(Code_Near_Jump)
  FFFFC1ED  8404              mov.b   r4, 14h+var_4[sp]
  FFFFC1EF  7FB8              clrpsw  i
loc_FFFFC1F1:
  ; XREF IN: 0xFFFFC1F6(Code_Near_Jump)
  FFFFC1F1  FD6A05            mvfc    psw, r5
  FFFFC1F4  7D05              btst    #10h, r5
  FFFFC1F6  21FB              bne.b   loc_FFFFC1F1  ; XREF OUT: 0xFFFFC1F1:loc_FFFFC1F1
  FFFFC1F8  B125              movu.b  4[r2], r5
  FFFFC1FA  FD74C538          tst     #38h, r5 ; '8'
  FFFFC1FE  2012              beq.b   loc_FFFFC210  ; XREF OUT: 0xFFFFC210:loc_FFFFC210
  FFFFC200  B125              movu.b  4[r2], r5
  FFFFC202  7625C700          and     #0C7h, r5
  FFFFC206  8125              mov.b   r5, 4[r2]
loc_FFFFC208:
  ; XREF IN: 0xFFFFC20E(Code_Near_Jump)
  FFFFC208  B125              movu.b  4[r2], r5
  FFFFC20A  FD74C538          tst     #38h, r5 ; '8'
  FFFFC20E  21FA              bne.b   loc_FFFFC208  ; XREF OUT: 0xFFFFC208:loc_FFFFC208
loc_FFFFC210:
  ; XREF IN: 0xFFFFC1FE(Code_Near_Jump)
  FFFFC210  B405              movu.b  14h+var_4[sp], r5
  FFFFC212  6105              cmp     #0, r5
  FFFFC214  13                beq.s   loc_FFFFC217  ; XREF OUT: 0xFFFFC217:loc_FFFFC217
  FFFFC215  7FA8              setpsw  i
loc_FFFFC217:
  ; XREF IN: 0xFFFFC1D0(Code_Near_Jump), 0xFFFFC214(Code_Near_Jump)
  FFFFC217  6611              mov.l   #1, r1
  FFFFC219  3933FF            bsr.w   sub_FFFFC14C  ; XREF OUT: 0xFFFFC14C:sub_FFFFC14C
loc_FFFFC21C:
  ; XREF IN: 0xFFFFC1BD(Code_Near_Jump)
  FFFFC21C  A80D              mov.l   14h+var_10[sp], r5
  FFFFC21E  6105              cmp     #0, r5
  FFFFC220  219F              bne.b   loc_FFFFC1BF  ; XREF OUT: 0xFFFFC1BF:loc_FFFFC1BF
loc_FFFFC222:
  ; XREF IN: 0xFFFFC1E1(Code_Near_Jump)
  FFFFC222  B201              movu.b  14h+var_C[sp], r1
  FFFFC224  6705              rtsd    #5
