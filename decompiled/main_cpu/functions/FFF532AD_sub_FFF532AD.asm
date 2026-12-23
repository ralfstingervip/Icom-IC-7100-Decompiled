; ============================================================================
; Function: sub_FFF532AD
; Address:  0xFFF532AD - 0xFFF53336 (size=137 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF38B1E (sub_FFF38B1C) [Code_Near_Jump]
;   <- 0xFFF38B34 (sub_FFF38B22) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF53F50 (sub_FFF53F50) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF4D508 (sub_FFF4D508) [Code_Near_Call]
;   -> 0xFFF4D4E8 (sub_FFF4D4E8) [Code_Near_Call]
;   -> 0xFFF4D4CD (sub_FFF4D4CD) [Code_Near_Call]
;   -> 0xFFF5AE35 (sub_FFF5AE35) [Code_Near_Call]
;   -> 0xFFF53BCF (sub_FFF53BCF) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

sub_FFF532AD:
  ; XREF IN: 0xFFF38B1E(Code_Near_Jump), 0xFFF38B34(Code_Near_Call)
  FFF532AD  7EA6              push.l  r6
  FFF532AF  7100F0            add     #-10h, sp, sp
  FFF532B2  5B16              movu.b  r1, r6
  FFF532B4  059C0C00          bsr.a   sub_FFF53F50  ; XREF OUT: 0xFFF53F50:sub_FFF53F50
  FFF532B8  6101              cmp     #0, r1
  FFF532BA  2112              bne.b   loc_FFF532CC  ; XREF OUT: 0xFFF532CC:loc_FFF532CC
  FFF532BC  6106              cmp     #0, r6
  FFF532BE  2073              beq.b   loc_FFF53331  ; XREF OUT: 0xFFF53331:loc_FFF53331
  FFF532C0  6603              mov.l   #0, r3
  FFF532C2  6612              mov.l   #1, r2
  FFF532C4  6631              mov.l   #3, r1
  FFF532C6  05E8DCFB          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF532CA  2E67              bra.b   loc_FFF53331  ; XREF OUT: 0xFFF53331:loc_FFF53331
loc_FFF532CC:
  ; XREF IN: 0xFFF532BA(Code_Near_Jump)
  FFF532CC  FB52E7EB0000      mov.l   #byte_EBE7, r5  ; XREF OUT: 0x0000EBE7:byte_EBE7
  FFF532D2  5852              movu.b  [r5], r2
  FFF532D4  EF01              mov.l   sp, r1
  FFF532D6  0532A2FF          bsr.a   sub_FFF4D508  ; XREF OUT: 0xFFF4D508:sub_FFF4D508
  FFF532DA  FB52E7EB0000      mov.l   #byte_EBE7, r5  ; XREF OUT: 0x0000EBE7:byte_EBE7
  FFF532E0  5851              movu.b  [r5], r1
  FFF532E2  0506A2FF          bsr.a   sub_FFF4D4E8  ; XREF OUT: 0xFFF4D4E8:sub_FFF4D4E8
  FFF532E6  6121              cmp     #2, r1
  FFF532E8  2134              bne.b   loc_FFF5331C  ; XREF OUT: 0xFFF5331C:loc_FFF5331C
  FFF532EA  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF532F0  595185            movu.b  85h[r5], r1
  FFF532F3  05DAA1FF          bsr.a   sub_FFF4D4CD  ; XREF OUT: 0xFFF4D4CD:sub_FFF4D4CD
  FFF532F7  EF12              mov.l   r1, r2
  FFF532F9  7551C8            cmp     #-38h, r1
  FFF532FC  2220              bgeu.b  loc_FFF5331C  ; XREF OUT: 0xFFF5331C:loc_FFF5331C
  FFF532FE  710108            add     #10h+var_8, sp, r1
  FFF53301  05347B00          bsr.a   sub_FFF5AE35  ; XREF OUT: 0xFFF5AE35:sub_FFF5AE35
  FFF53305  B18C              movu.b  10h+var_9[sp], r4
  FFF53307  45040F            cmp     10h+var_1[sp], r4
  FFF5330A  2112              bne.b   loc_FFF5331C  ; XREF OUT: 0xFFF5331C:loc_FFF5331C
  FFF5330C  6106              cmp     #0, r6
  FFF5330E  2023              beq.b   loc_FFF53331  ; XREF OUT: 0xFFF53331:loc_FFF53331
  FFF53310  6603              mov.l   #0, r3
  FFF53312  6612              mov.l   #1, r2
  FFF53314  6621              mov.l   #2, r1
  FFF53316  0598DCFB          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF5331A  2E17              bra.b   loc_FFF53331  ; XREF OUT: 0xFFF53331:loc_FFF53331
loc_FFF5331C:
  ; XREF IN: 0xFFF532E8(Code_Near_Jump), 0xFFF532FC(Code_Near_Jump), 0xFFF5330A(Code_Near_Jump)
  FFF5331C  6106              cmp     #0, r6
  FFF5331E  200E              beq.b   loc_FFF5332C  ; XREF OUT: 0xFFF5332C:loc_FFF5332C
  FFF53320  EF01              mov.l   sp, r1
  FFF53322  6662              mov.l   #6, r2
  FFF53324  05AB0800          bsr.a   sub_FFF53BCF  ; XREF OUT: 0xFFF53BCF:sub_FFF53BCF
  FFF53328  05B640FE          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF5332C:
  ; XREF IN: 0xFFF5331E(Code_Near_Jump)
  FFF5332C  6611              mov.l   #1, r1
  FFF5332E  3F6605            rtsd    #14h, r6-r6
loc_FFF53331:
  ; XREF IN: 0xFFF532BE(Code_Near_Jump), 0xFFF532CA(Code_Near_Jump), 0xFFF5330E(Code_Near_Jump), 0xFFF5331A(Code_Near_Jump)
  FFF53331  6621              mov.l   #2, r1
  FFF53333  3F6605            rtsd    #14h, r6-r6
