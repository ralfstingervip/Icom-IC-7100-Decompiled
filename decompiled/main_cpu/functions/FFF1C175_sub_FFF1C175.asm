; ============================================================================
; Function: sub_FFF1C175
; Address:  0xFFF1C175 - 0xFFF1C24C (size=215 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BF81 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF246FB (sub_FFF246FB) [Code_Near_Call]
;   -> 0xFFF24ECC (sub_FFF24ECC) [Code_Near_Call]
;   -> 0xFFF2BE69 (sub_FFF2BE69) [Code_Near_Call]
;   -> 0xFFF28586 (sub_FFF28586) [Code_Near_Call]
; ============================================================================

sub_FFF1C175:
  ; XREF IN: 0xFFF1BF81(Code_Near_Call)
  FFF1C175  6E68              pushm   r6-r8
  FFF1C177  EF18              mov.l   r1, r8
  FFF1C179  FB7280B90000      mov.l   #byte_B980, r7  ; XREF OUT: 0x0000B980:byte_B980
  FFF1C17F  FB62ABD50000      mov.l   #byte_D5AB, r6  ; XREF OUT: 0x0000D5AB:byte_D5AB
loc_FFF1C185:
  ; XREF IN: 0xFFF1C18B(Code_Near_Jump), 0xFFF1C18F(Code_Near_Jump)
  FFF1C185  05768500          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF1C189  F474              btst    #4, [r7].b
  FFF1C18B  21FA              bne.b   loc_FFF1C185  ; XREF OUT: 0xFFF1C185:loc_FFF1C185
  FFF1C18D  F460              btst    #0, [r6].b
  FFF1C18F  21F6              bne.b   loc_FFF1C185  ; XREF OUT: 0xFFF1C185:loc_FFF1C185
  FFF1C191  5B81              movu.b  r8, r1
  FFF1C193  05398D00          bsr.a   sub_FFF24ECC  ; XREF OUT: 0xFFF24ECC:sub_FFF24ECC
  FFF1C197  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1C19D  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF1C1A3  3C5701            mov.b   #1, 7[r5]
  FFF1C1A6  F53083            btst    #0, 83h[r3].b
  FFF1C1A9  FCFD5209          bmgeu   #7, 9[r5].b
  FFF1C1AD  05BCFC00          bsr.a   sub_FFF2BE69  ; XREF OUT: 0xFFF2BE69:sub_FFF2BE69
  FFF1C1B1  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1C1B7  6602              mov.l   #0, r2
  FFF1C1B9  7C01              btst    #0, r1
  FFF1C1BB  FCF95209          bmgeu   #6, 9[r5].b
  FFF1C1BF  EF21              mov.l   r2, r1
  FFF1C1C1  05C5C300          bsr.a   sub_FFF28586  ; XREF OUT: 0xFFF28586:sub_FFF28586
  FFF1C1C5  F060              bset    #0, [r6].b
loc_FFF1C1C7:
  ; XREF IN: 0xFFF1C1CD(Code_Near_Jump), 0xFFF1C1D1(Code_Near_Jump)
  FFF1C1C7  05348500          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF1C1CB  F474              btst    #4, [r7].b
  FFF1C1CD  21FA              bne.b   loc_FFF1C1C7  ; XREF OUT: 0xFFF1C1C7:loc_FFF1C1C7
  FFF1C1CF  F460              btst    #0, [r6].b
  FFF1C1D1  21F6              bne.b   loc_FFF1C1C7  ; XREF OUT: 0xFFF1C1C7:loc_FFF1C1C7
  FFF1C1D3  FB8243DA0000      mov.l   #byte_DA43, r8  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF1C1D9  F9840E00          mov.b   #0, 0Eh[r8]
loc_FFF1C1DD:
  ; XREF IN: 0xFFF1C1E2(Code_Near_Jump)
  FFF1C1DD  59850E            movu.b  0Eh[r8], r5
  FFF1C1E0  6155              cmp     #5, r5
  FFF1C1E2  23FB              bltu.b  loc_FFF1C1DD  ; XREF OUT: 0xFFF1C1DD:loc_FFF1C1DD
  FFF1C1E4  6602              mov.l   #0, r2
  FFF1C1E6  6611              mov.l   #1, r1
  FFF1C1E8  059EC300          bsr.a   sub_FFF28586  ; XREF OUT: 0xFFF28586:sub_FFF28586
  FFF1C1EC  F060              bset    #0, [r6].b
loc_FFF1C1EE:
  ; XREF IN: 0xFFF1C1F4(Code_Near_Jump), 0xFFF1C1F8(Code_Near_Jump)
  FFF1C1EE  050D8500          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF1C1F2  F474              btst    #4, [r7].b
  FFF1C1F4  21FA              bne.b   loc_FFF1C1EE  ; XREF OUT: 0xFFF1C1EE:loc_FFF1C1EE
  FFF1C1F6  F460              btst    #0, [r6].b
  FFF1C1F8  21F6              bne.b   loc_FFF1C1EE  ; XREF OUT: 0xFFF1C1EE:loc_FFF1C1EE
  FFF1C1FA  F9840E00          mov.b   #0, 0Eh[r8]
loc_FFF1C1FE:
  ; XREF IN: 0xFFF1C204(Code_Near_Jump)
  FFF1C1FE  59850E            movu.b  0Eh[r8], r5
  FFF1C201  755550            cmp     #50h, r5 ; 'P'
  FFF1C204  23FA              bltu.b  loc_FFF1C1FE  ; XREF OUT: 0xFFF1C1FE:loc_FFF1C1FE
  FFF1C206  6612              mov.l   #1, r2
  FFF1C208  EF21              mov.l   r2, r1
  FFF1C20A  057CC300          bsr.a   sub_FFF28586  ; XREF OUT: 0xFFF28586:sub_FFF28586
  FFF1C20E  F060              bset    #0, [r6].b
loc_FFF1C210:
  ; XREF IN: 0xFFF1C216(Code_Near_Jump), 0xFFF1C21A(Code_Near_Jump)
  FFF1C210  05EB8400          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF1C214  F474              btst    #4, [r7].b
  FFF1C216  21FA              bne.b   loc_FFF1C210  ; XREF OUT: 0xFFF1C210:loc_FFF1C210
  FFF1C218  F460              btst    #0, [r6].b
  FFF1C21A  21F6              bne.b   loc_FFF1C210  ; XREF OUT: 0xFFF1C210:loc_FFF1C210
  FFF1C21C  F9840E00          mov.b   #0, 0Eh[r8]
loc_FFF1C220:
  ; XREF IN: 0xFFF1C226(Code_Near_Jump)
  FFF1C220  59850E            movu.b  0Eh[r8], r5
  FFF1C223  755596            cmp     #-6Ah, r5
  FFF1C226  23FA              bltu.b  loc_FFF1C220  ; XREF OUT: 0xFFF1C220:loc_FFF1C220
  FFF1C228  6602              mov.l   #0, r2
  FFF1C22A  EF21              mov.l   r2, r1
  FFF1C22C  055AC300          bsr.a   sub_FFF28586  ; XREF OUT: 0xFFF28586:sub_FFF28586
  FFF1C230  F060              bset    #0, [r6].b
loc_FFF1C232:
  ; XREF IN: 0xFFF1C238(Code_Near_Jump), 0xFFF1C23C(Code_Near_Jump)
  FFF1C232  05C98400          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF1C236  F474              btst    #4, [r7].b
  FFF1C238  21FA              bne.b   loc_FFF1C232  ; XREF OUT: 0xFFF1C232:loc_FFF1C232
  FFF1C23A  F460              btst    #0, [r6].b
  FFF1C23C  21F6              bne.b   loc_FFF1C232  ; XREF OUT: 0xFFF1C232:loc_FFF1C232
  FFF1C23E  F9840E00          mov.b   #0, 0Eh[r8]
loc_FFF1C242:
  ; XREF IN: 0xFFF1C247(Code_Near_Jump)
  FFF1C242  59850E            movu.b  0Eh[r8], r5
  FFF1C245  6155              cmp     #5, r5
  FFF1C247  23FB              bltu.b  loc_FFF1C242  ; XREF OUT: 0xFFF1C242:loc_FFF1C242
  FFF1C249  3F6803            rtsd    #0Ch, r6-r8
