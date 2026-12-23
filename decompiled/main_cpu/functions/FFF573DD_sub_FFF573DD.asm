; ============================================================================
; Function: sub_FFF573DD
; Address:  0xFFF573DD - 0xFFF57405 (size=40 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF4D14F (sub_FFF4D14F) [Code_Near_Jump]
;   <- 0xFFF4D8C0 (sub_FFF4D8B5) [Code_Near_Call]
;   <- 0xFFF4D973 (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4D98D (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4D9EB (sub_FFF4D9CC) [Code_Near_Call]
;   <- 0xFFF4DB01 (sub_FFF4DAE7) [Code_Near_Call]
;   <- 0xFFF57798 (sub_FFF4D2AB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD3C: '        '
; ============================================================================

sub_FFF573DD:
  ; XREF IN: 0xFFF4D14F(Code_Near_Jump), 0xFFF4D8C0(Code_Near_Call), 0xFFF4D973(Code_Near_Call), 0xFFF4D98D(Code_Near_Call), 0xFFF4D9EB(Code_Near_Call), 0xFFF4DB01(Code_Near_Call), 0xFFF57798(Code_Near_Call)
  FFF573DD  FB52B40F0000      mov.l   #byte_FB4, r5  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF573E3  A8DC              mov.l   0Ch[r5], r4
  FFF573E5  594538            movu.b  38h[r4], r5
  FFF573E8  755547            cmp     #47h, r5 ; 'G'
  FFF573EB  2114              bne.b   loc_FFF573FF  ; XREF OUT: 0xFFF573FF:loc_FFF573FF
  FFF573ED  FB223CCDF9FF      mov.l   #asc_FFF9CD3C, r2; "        "  ; XREF OUT: 0xFFF9CD3C:asc_FFF9CD3C
  FFF573F3  714129            add     #29h, r4, r1 ; ')'
  FFF573F6  6683              mov.l   #8, r3
  FFF573F8  05034202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF573FC  6101              cmp     #0, r1
  FFF573FE  1C                bne.s   loc_FFF57402  ; XREF OUT: 0xFFF57402:loc_FFF57402
loc_FFF573FF:
  ; XREF IN: 0xFFF573EB(Code_Near_Jump)
  FFF573FF  6601              mov.l   #0, r1
  FFF57401  02                rts
loc_FFF57402:
  ; XREF IN: 0xFFF573FE(Code_Near_Jump)
  FFF57402  6611              mov.l   #1, r1
  FFF57404  02                rts
