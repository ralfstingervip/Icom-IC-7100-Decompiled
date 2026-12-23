; ============================================================================
; Function: sub_FFF28ED0
; Address:  0xFFF28ED0 - 0xFFF28FBC (size=236 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C132 (sub_FFF1C0A5) [Code_Near_Call]
; Callees (51):
;   -> 0xFFF39314 (sub_FFF39314) [Code_Near_Call]
;   -> 0xFFF39516 (sub_FFF39516) [Code_Near_Call]
;   -> 0xFFF0F487 (sub_FFF0F487) [Code_Near_Call]
;   -> 0xFFF107BA (sub_FFF107BA) [Code_Near_Call]
;   -> 0xFFF43283 (sub_FFF43283) [Code_Near_Call]
;   -> 0xFFF19934 (sub_FFF19934) [Code_Near_Call]
;   -> 0xFFF1DECF (sub_FFF1DECF) [Code_Near_Call]
;   -> 0xFFF06F87 (sub_FFF06F87) [Code_Near_Call]
;   -> 0xFFF034B5 (sub_FFF034B5) [Code_Near_Call]
;   -> 0xFFF04789 (sub_FFF04789) [Code_Near_Call]
;   -> 0xFFF50579 (sub_FFF50579) [Code_Near_Call]
;   -> 0xFFF421AB (sub_FFF421AB) [Code_Near_Call]
;   -> 0xFFF416F9 (sub_FFF416F9) [Code_Near_Call]
;   -> 0xFFF4184B (sub_FFF4184B) [Code_Near_Call]
;   -> 0xFFF42681 (sub_FFF42681) [Code_Near_Call]
;   -> 0xFFF18D60 (sub_FFF18D60) [Code_Near_Call]
;   -> 0xFFF05C1A (sub_FFF05C0F) [Code_Near_Call]
;   -> 0xFFF19636 (sub_FFF19636) [Code_Near_Call]
;   -> 0xFFF1987A (sub_FFF1987A) [Code_Near_Call]
;   -> 0xFFF35D6D (sub_FFF35D6D) [Code_Near_Call]
;   -> 0xFFF1268F (sub_FFF1268F) [Code_Near_Call]
;   -> 0xFFF19765 (sub_FFF19765) [Code_Near_Call]
;   -> 0xFFF4EBC0 (sub_FFF4EBC0) [Code_Near_Call]
;   -> 0xFFF458BE (sub_FFF458BE) [Code_Near_Call]
;   -> 0xFFF4577C (sub_FFF4577C) [Code_Near_Call]
;   -> 0xFFF43DFA (sub_FFF43DFA) [Code_Near_Call]
;   -> 0xFFF43F71 (sub_FFF43F71) [Code_Near_Call]
;   -> 0xFFF44187 (sub_FFF44187) [Code_Near_Call]
;   -> 0xFFF441E1 (sub_FFF441E1) [Code_Near_Call]
;   -> 0xFFF44211 (sub_FFF44211) [Code_Near_Call]
;   -> 0xFFF44368 (sub_FFF44368) [Code_Near_Call]
;   -> 0xFFF442C2 (sub_FFF442C2) [Code_Near_Call]
;   -> 0xFFF43DEA (sub_FFF43DEA) [Code_Near_Call]
;   -> 0xFFF46159 (sub_FFF46159) [Code_Near_Call]
;   -> 0xFFF47B13 (sub_FFF47B13) [Code_Near_Call]
;   -> 0xFFF4E683 (sub_FFF4E683) [Code_Near_Call]
;   -> 0xFFF45E82 (sub_FFF45E82) [Code_Near_Call]
;   -> 0xFFF1832D (sub_FFF1832D) [Code_Near_Call]
;   -> 0xFFF363A5 (sub_FFF363A5) [Code_Near_Call]
;   -> 0xFFF194A2 (sub_FFF194A2) [Code_Near_Call]
;   -> 0xFFF190F0 (sub_FFF190F0) [Code_Near_Call]
;   -> 0xFFF193E0 (sub_FFF193E0) [Code_Near_Call]
;   -> 0xFFF196CB (sub_FFF196CB) [Code_Near_Call]
;   -> 0xFFF1366C (sub_FFF1366C) [Code_Near_Call]
;   -> 0xFFF3DEA3 (sub_FFF3DEA3) [Code_Near_Call]
;   -> 0xFFF34ECA (sub_FFF34ECA) [Code_Near_Call]
;   -> 0xFFF35127 (sub_FFF35127) [Code_Near_Call]
;   -> 0xFFF24B9F (sub_FFF24B9F) [Code_Near_Call]
;   -> 0xFFF24FE3 (sub_FFF24FE3) [Code_Near_Call]
;   -> 0xFFF246FB (sub_FFF246FB) [Code_Near_Call]
;   ... (1 more callees)
; ============================================================================

sub_FFF28ED0:
  ; XREF IN: 0xFFF1C132(Code_Near_Call), 0xFFF28FB8(Code_Near_Jump)
  FFF28ED0  05440401          bsr.a   sub_FFF39314  ; XREF OUT: 0xFFF39314:sub_FFF39314
  FFF28ED4  05420601          bsr.a   sub_FFF39516  ; XREF OUT: 0xFFF39516:sub_FFF39516
  FFF28ED8  05AF65FE          bsr.a   sub_FFF0F487  ; XREF OUT: 0xFFF0F487:sub_FFF0F487
  FFF28EDC  6601              mov.l   #0, r1
  FFF28EDE  05DC78FE          bsr.a   sub_FFF107BA  ; XREF OUT: 0xFFF107BA:sub_FFF107BA
  FFF28EE2  05A1A301          bsr.a   sub_FFF43283  ; XREF OUT: 0xFFF43283:sub_FFF43283
  FFF28EE6  054E0AFF          bsr.a   sub_FFF19934  ; XREF OUT: 0xFFF19934:sub_FFF19934
  FFF28EEA  05E54FFF          bsr.a   sub_FFF1DECF  ; XREF OUT: 0xFFF1DECF:sub_FFF1DECF
  FFF28EEE  0599E0FD          bsr.a   sub_FFF06F87  ; XREF OUT: 0xFFF06F87:sub_FFF06F87
  FFF28EF2  05C3A5FD          bsr.a   sub_FFF034B5  ; XREF OUT: 0xFFF034B5:sub_FFF034B5
  FFF28EF6  0593B8FD          bsr.a   sub_FFF04789  ; XREF OUT: 0xFFF04789:sub_FFF04789
  FFF28EFA  057F7602          bsr.a   sub_FFF50579  ; XREF OUT: 0xFFF50579:sub_FFF50579
  FFF28EFE  05AD9201          bsr.a   sub_FFF421AB  ; XREF OUT: 0xFFF421AB:sub_FFF421AB
  FFF28F02  05F78701          bsr.a   sub_FFF416F9  ; XREF OUT: 0xFFF416F9:sub_FFF416F9
  FFF28F06  05458901          bsr.a   sub_FFF4184B  ; XREF OUT: 0xFFF4184B:sub_FFF4184B
  FFF28F0A  05779701          bsr.a   sub_FFF42681  ; XREF OUT: 0xFFF42681:sub_FFF42681
  FFF28F0E  0552FEFE          bsr.a   sub_FFF18D60  ; XREF OUT: 0xFFF18D60:sub_FFF18D60
  FFF28F12  0508CDFD          bsr.a   loc_FFF05C1A  ; XREF OUT: 0xFFF05C1A:loc_FFF05C1A
  FFF28F16  052007FF          bsr.a   sub_FFF19636  ; XREF OUT: 0xFFF19636:sub_FFF19636
  FFF28F1A  056009FF          bsr.a   sub_FFF1987A  ; XREF OUT: 0xFFF1987A:sub_FFF1987A
  FFF28F1E  054FCE00          bsr.a   sub_FFF35D6D  ; XREF OUT: 0xFFF35D6D:sub_FFF35D6D
  FFF28F22  056D97FE          bsr.a   sub_FFF1268F  ; XREF OUT: 0xFFF1268F:sub_FFF1268F
  FFF28F26  053F08FF          bsr.a   sub_FFF19765  ; XREF OUT: 0xFFF19765:sub_FFF19765
  FFF28F2A  05965C02          bsr.a   sub_FFF4EBC0  ; XREF OUT: 0xFFF4EBC0:sub_FFF4EBC0
  FFF28F2E  0590C901          bsr.a   sub_FFF458BE  ; XREF OUT: 0xFFF458BE:sub_FFF458BE
  FFF28F32  054AC801          bsr.a   sub_FFF4577C  ; XREF OUT: 0xFFF4577C:sub_FFF4577C
  FFF28F36  05C4AE01          bsr.a   sub_FFF43DFA  ; XREF OUT: 0xFFF43DFA:sub_FFF43DFA
  FFF28F3A  0537B001          bsr.a   sub_FFF43F71  ; XREF OUT: 0xFFF43F71:sub_FFF43F71
  FFF28F3E  0549B201          bsr.a   sub_FFF44187  ; XREF OUT: 0xFFF44187:sub_FFF44187
  FFF28F42  059FB201          bsr.a   sub_FFF441E1  ; XREF OUT: 0xFFF441E1:sub_FFF441E1
  FFF28F46  05CBB201          bsr.a   sub_FFF44211  ; XREF OUT: 0xFFF44211:sub_FFF44211
  FFF28F4A  051EB401          bsr.a   sub_FFF44368  ; XREF OUT: 0xFFF44368:sub_FFF44368
  FFF28F4E  0574B301          bsr.a   sub_FFF442C2  ; XREF OUT: 0xFFF442C2:sub_FFF442C2
  FFF28F52  0598AE01          bsr.a   sub_FFF43DEA  ; XREF OUT: 0xFFF43DEA:sub_FFF43DEA
  FFF28F56  0503D201          bsr.a   sub_FFF46159  ; XREF OUT: 0xFFF46159:sub_FFF46159
  FFF28F5A  05B9EB01          bsr.a   sub_FFF47B13  ; XREF OUT: 0xFFF47B13:sub_FFF47B13
  FFF28F5E  05255702          bsr.a   sub_FFF4E683  ; XREF OUT: 0xFFF4E683:sub_FFF4E683
  FFF28F62  0520CF01          bsr.a   sub_FFF45E82  ; XREF OUT: 0xFFF45E82:sub_FFF45E82
  FFF28F66  05C7F3FE          bsr.a   sub_FFF1832D  ; XREF OUT: 0xFFF1832D:sub_FFF1832D
  FFF28F6A  6601              mov.l   #0, r1
  FFF28F6C  0539D400          bsr.a   sub_FFF363A5  ; XREF OUT: 0xFFF363A5:sub_FFF363A5
  FFF28F70  053205FF          bsr.a   sub_FFF194A2  ; XREF OUT: 0xFFF194A2:sub_FFF194A2
  FFF28F74  057C01FF          bsr.a   sub_FFF190F0  ; XREF OUT: 0xFFF190F0:sub_FFF190F0
  FFF28F78  056804FF          bsr.a   sub_FFF193E0  ; XREF OUT: 0xFFF193E0:sub_FFF193E0
  FFF28F7C  054F07FF          bsr.a   sub_FFF196CB  ; XREF OUT: 0xFFF196CB:sub_FFF196CB
  FFF28F80  05ECA6FE          bsr.a   sub_FFF1366C  ; XREF OUT: 0xFFF1366C:sub_FFF1366C
  FFF28F84  051F4F01          bsr.a   sub_FFF3DEA3  ; XREF OUT: 0xFFF3DEA3:sub_FFF3DEA3
  FFF28F88  0542BF00          bsr.a   sub_FFF34ECA  ; XREF OUT: 0xFFF34ECA:sub_FFF34ECA
  FFF28F8C  059BC100          bsr.a   sub_FFF35127  ; XREF OUT: 0xFFF35127:sub_FFF35127
  FFF28F90  050FBCFF          bsr.a   sub_FFF24B9F  ; XREF OUT: 0xFFF24B9F:sub_FFF24B9F
  FFF28F94  054FC0FF          bsr.a   sub_FFF24FE3  ; XREF OUT: 0xFFF24FE3:sub_FFF24FE3
  FFF28F98  0563B7FF          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF28F9C  FB32B8D50000      mov.l   #byte_D5B8, r3  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF28FA2  5835              movu.b  [r3], r5
  FFF28FA4  6105              cmp     #0, r5
  FFF28FA6  2115              bne.b   loc_FFF28FBB  ; XREF OUT: 0xFFF28FBB:loc_FFF28FBB
  FFF28FA8  6601              mov.l   #0, r1
  FFF28FAA  0500B5FF          bsr.a   sub_FFF244AA  ; XREF OUT: 0xFFF244AA:sub_FFF244AA
  FFF28FAE  FB42B9D50000      mov.l   #byte_D5B9, r4  ; XREF OUT: 0x0000D5B9:byte_D5B9
  FFF28FB4  5845              movu.b  [r4], r5
  FFF28FB6  6105              cmp     #0, r5
  FFF28FB8  3A18FF            beq.w   sub_FFF28ED0  ; XREF OUT: 0xFFF28ED0:sub_FFF28ED0
loc_FFF28FBB:
  ; XREF IN: 0xFFF28FA6(Code_Near_Jump)
  FFF28FBB  02                rts
