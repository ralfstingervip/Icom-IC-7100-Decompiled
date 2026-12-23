; ============================================================================
; Function: sub_FFF2F9C5
; Address:  0xFFF2F9C5 - 0xFFF2FA3C (size=119 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF1157C (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF30625 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30B49 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30D7A (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF31271 (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF3149D (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF31691 (sub_FFF315A4) [Code_Near_Call]
;   <- 0xFFF319BD (sub_FFF31981) [Code_Near_Call]
;   <- 0xFFF31AB5 (sub_FFF31A79) [Code_Near_Call]
;   <- 0xFFF52124 (sub_FFF52032) [Code_Near_Call]
;   <- 0xFFF52150 (sub_FFF52032) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5B952 (sub_FFF5B952) [Code_Near_Call]
;   -> 0xFFF560FE (sub_FFF560FE) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF2F9C5:
  ; XREF IN: 0xFFF1157C(Code_Near_Call), 0xFFF30625(Code_Near_Call), 0xFFF30B49(Code_Near_Call), 0xFFF30D7A(Code_Near_Call), 0xFFF31271(Code_Near_Call), 0xFFF3149D(Code_Near_Call), 0xFFF31691(Code_Near_Call), 0xFFF319BD(Code_Near_Call), ... (+3)
  FFF2F9C5  6E69              pushm   r6-r9
  FFF2F9C7  7100E8            add     #-18h, sp, sp
  FFF2F9CA  EF26              mov.l   r2, r6
  FFF2F9CC  EF19              mov.l   r1, r9
  FFF2F9CE  5B38              movu.b  r3, r8
  FFF2F9D0  FB2297C8F9FF      mov.l   #off_FFF9C897, r2  ; XREF OUT: 0xFFF9C897:off_FFF9C897
  FFF2F9D6  6643              mov.l   #4, r3
  FFF2F9D8  EF61              mov.l   r6, r1
  FFF2F9DA  0521BC04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2F9DE  6607              mov.l   #0, r7
  FFF2F9E0  6101              cmp     #0, r1
  FFF2F9E2  1B                bne.s   loc_FFF2F9E5  ; XREF OUT: 0xFFF2F9E5:loc_FFF2F9E5
  FFF2F9E3  6617              mov.l   #1, r7
loc_FFF2F9E5:
  ; XREF IN: 0xFFF2F9E2(Code_Near_Jump)
  FFF2F9E5  EF01              mov.l   sp, r1
  FFF2F9E7  EF62              mov.l   r6, r2
  FFF2F9E9  0569BF02          bsr.a   sub_FFF5B952  ; XREF OUT: 0xFFF5B952:sub_FFF5B952
  FFF2F9ED  EF02              mov.l   sp, r2
  FFF2F9EF  71010C            add     #18h+var_C, sp, r1
  FFF2F9F2  EF83              mov.l   r8, r3
  FFF2F9F4  EF74              mov.l   r7, r4
  FFF2F9F6  05086702          bsr.a   sub_FFF560FE  ; XREF OUT: 0xFFF560FE:sub_FFF560FE
  FFF2F9FA  3C0E13            mov.b   #13h, 18h+var_A[sp]
  FFF2F9FD  6108              cmp     #0, r8
  FFF2F9FF  10                beq.s   loc_FFF2FA07  ; XREF OUT: 0xFFF2FA07:loc_FFF2FA07
  FFF2FA00  3C8127            mov.b   #27h, 18h+var_7[sp] ; '''
  FFF2FA03  754522            mov.l   #22h, r5 ; '"'
  FFF2FA06  0F                bra.s   loc_FFF2FA0D  ; XREF OUT: 0xFFF2FA0D:loc_FFF2FA0D
loc_FFF2FA07:
  ; XREF IN: 0xFFF2F9FF(Code_Near_Jump)
  FFF2FA07  3C812E            mov.b   #2Eh, 18h+var_7[sp] ; '.'
  FFF2FA0A  754527            mov.l   #27h, r5 ; '''
loc_FFF2FA0D:
  ; XREF IN: 0xFFF2FA06(Code_Near_Jump)
  FFF2FA0D  8505              mov.b   r5, 18h+var_4[sp]
  FFF2FA0F  71010C            add     #18h+var_C, sp, r1
  FFF2FA12  66F4              mov.l   #0Fh, r4
  FFF2FA14  754330            mov.l   #30h, r3 ; '0'
  FFF2FA17  66A2              mov.l   #0Ah, r2
  FFF2FA19  053A86FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2FA1D  6107              cmp     #0, r7
  FFF2FA1F  2011              beq.b   loc_FFF2FA30  ; XREF OUT: 0xFFF2FA30:loc_FFF2FA30
  FFF2FA21  71010C            add     #18h+var_C, sp, r1
  FFF2FA24  754414            mov.l   #14h, r4
  FFF2FA27  75432D            mov.l   #2Dh, r3 ; '-'
  FFF2FA2A  66A2              mov.l   #0Ah, r2
  FFF2FA2C  052786FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
loc_FFF2FA30:
  ; XREF IN: 0xFFF2FA1F(Code_Near_Jump)
  FFF2FA30  71020C            add     #18h+var_C, sp, r2
  FFF2FA33  66A3              mov.l   #0Ah, r3
  FFF2FA35  EF91              mov.l   r9, r1
  FFF2FA37  7F8F              smovf
  FFF2FA39  3F690A            rtsd    #28h, r6-r9
