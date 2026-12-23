; ============================================================================
; Function: sub_FFF2FA3C
; Address:  0xFFF2FA3C - 0xFFF2FAB3 (size=119 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF115AF (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF30633 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30B55 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30D85 (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF3127B (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF314A8 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF3169D (sub_FFF315A4) [Code_Near_Call]
;   <- 0xFFF319DA (sub_FFF31981) [Code_Near_Call]
;   <- 0xFFF31AC0 (sub_FFF31A79) [Code_Near_Call]
;   <- 0xFFF52168 (sub_FFF52032) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5B8E1 (sub_FFF5B8E1) [Code_Near_Call]
;   -> 0xFFF56285 (sub_FFF56285) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF2FA3C:
  ; XREF IN: 0xFFF115AF(Code_Near_Call), 0xFFF30633(Code_Near_Call), 0xFFF30B55(Code_Near_Call), 0xFFF30D85(Code_Near_Call), 0xFFF3127B(Code_Near_Call), 0xFFF314A8(Code_Near_Call), 0xFFF3169D(Code_Near_Call), 0xFFF319DA(Code_Near_Call), ... (+2)
  FFF2FA3C  6E69              pushm   r6-r9
  FFF2FA3E  7100E8            add     #-18h, sp, sp
  FFF2FA41  EF26              mov.l   r2, r6
  FFF2FA43  EF19              mov.l   r1, r9
  FFF2FA45  5B38              movu.b  r3, r8
  FFF2FA47  FB2297C8F9FF      mov.l   #off_FFF9C897, r2  ; XREF OUT: 0xFFF9C897:off_FFF9C897
  FFF2FA4D  6643              mov.l   #4, r3
  FFF2FA4F  EF61              mov.l   r6, r1
  FFF2FA51  05AABB04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2FA55  6607              mov.l   #0, r7
  FFF2FA57  6101              cmp     #0, r1
  FFF2FA59  1B                bne.s   loc_FFF2FA5C  ; XREF OUT: 0xFFF2FA5C:loc_FFF2FA5C
  FFF2FA5A  6617              mov.l   #1, r7
loc_FFF2FA5C:
  ; XREF IN: 0xFFF2FA59(Code_Near_Jump)
  FFF2FA5C  EF01              mov.l   sp, r1
  FFF2FA5E  EF62              mov.l   r6, r2
  FFF2FA60  0581BE02          bsr.a   sub_FFF5B8E1  ; XREF OUT: 0xFFF5B8E1:sub_FFF5B8E1
  FFF2FA64  EF02              mov.l   sp, r2
  FFF2FA66  71010C            add     #18h+var_C, sp, r1
  FFF2FA69  EF83              mov.l   r8, r3
  FFF2FA6B  EF74              mov.l   r7, r4
  FFF2FA6D  05186802          bsr.a   sub_FFF56285  ; XREF OUT: 0xFFF56285:sub_FFF56285
  FFF2FA71  3C0F13            mov.b   #13h, 18h+var_9[sp]
  FFF2FA74  6108              cmp     #0, r8
  FFF2FA76  10                beq.s   loc_FFF2FA7E  ; XREF OUT: 0xFFF2FA7E:loc_FFF2FA7E
  FFF2FA77  3C8227            mov.b   #27h, 18h+var_6[sp] ; '''
  FFF2FA7A  754522            mov.l   #22h, r5 ; '"'
  FFF2FA7D  0F                bra.s   loc_FFF2FA84  ; XREF OUT: 0xFFF2FA84:loc_FFF2FA84
loc_FFF2FA7E:
  ; XREF IN: 0xFFF2FA76(Code_Near_Jump)
  FFF2FA7E  3C822E            mov.b   #2Eh, 18h+var_6[sp] ; '.'
  FFF2FA81  754527            mov.l   #27h, r5 ; '''
loc_FFF2FA84:
  ; XREF IN: 0xFFF2FA7D(Code_Near_Jump)
  FFF2FA84  850D              mov.b   r5, 18h+var_3[sp]
  FFF2FA86  71010C            add     #18h+var_C, sp, r1
  FFF2FA89  66F4              mov.l   #0Fh, r4
  FFF2FA8B  754330            mov.l   #30h, r3 ; '0'
  FFF2FA8E  66B2              mov.l   #0Bh, r2
  FFF2FA90  05C385FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2FA94  6107              cmp     #0, r7
  FFF2FA96  2011              beq.b   loc_FFF2FAA7  ; XREF OUT: 0xFFF2FAA7:loc_FFF2FAA7
  FFF2FA98  71010C            add     #18h+var_C, sp, r1
  FFF2FA9B  754414            mov.l   #14h, r4
  FFF2FA9E  75432D            mov.l   #2Dh, r3 ; '-'
  FFF2FAA1  66B2              mov.l   #0Bh, r2
  FFF2FAA3  05B085FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
loc_FFF2FAA7:
  ; XREF IN: 0xFFF2FA96(Code_Near_Jump)
  FFF2FAA7  71020C            add     #18h+var_C, sp, r2
  FFF2FAAA  66B3              mov.l   #0Bh, r3
  FFF2FAAC  EF91              mov.l   r9, r1
  FFF2FAAE  7F8F              smovf
  FFF2FAB0  3F690A            rtsd    #28h, r6-r9
