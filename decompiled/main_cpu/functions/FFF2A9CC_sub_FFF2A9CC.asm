; ============================================================================
; Function: sub_FFF2A9CC
; Address:  0xFFF2A9CC - 0xFFF2AAC9 (size=253 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF07F95 (sub_FFF07F4C) [Code_Near_Call]
;   <- 0xFFF21F4F (sub_FFF21F1D) [Code_Near_Call]
; Callees (15):
;   -> 0xFFF2AB6F (sub_FFF2AB6F) [Code_Near_Call]
;   -> 0xFFF2AF57 (sub_FFF2AF57) [Code_Near_Call]
;   -> 0xFFF2B0F0 (sub_FFF2B0F0) [Code_Near_Call]
;   -> 0xFFF2B06D (sub_FFF2B06D) [Code_Near_Call]
;   -> 0xFFF3FD54 (sub_FFF3FD54) [Code_Near_Call]
;   -> 0xFFF3EADF (sub_FFF3EADF) [Code_Near_Call]
;   -> 0xFFF3EF15 (sub_FFF3EF15) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
;   -> 0xFFF3FD80 (sub_FFF3FD80) [Code_Near_Call]
; ============================================================================

sub_FFF2A9CC:
  ; XREF IN: 0xFFF07F95(Code_Near_Call), 0xFFF21F4F(Code_Near_Call)
  FFF2A9CC  6E67              pushm   r6-r7
  FFF2A9CE  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2A9D4  F5574A            btst    #7, 4Ah[r5].b
  FFF2A9D7  16                beq.s   loc_FFF2A9DD  ; XREF OUT: 0xFFF2A9DD:loc_FFF2A9DD
  FFF2A9D8  6617              mov.l   #1, r7
  FFF2A9DA  38EA00            bra.w   loc_FFF2AAC4  ; XREF OUT: 0xFFF2AAC4:loc_FFF2AAC4
loc_FFF2A9DD:
  ; XREF IN: 0xFFF2A9D7(Code_Near_Jump)
  FFF2A9DD  F5564A            btst    #6, 4Ah[r5].b
  FFF2A9E0  3BAD00            bne.w   loc_FFF2AA8D  ; XREF OUT: 0xFFF2AA8D:loc_FFF2AA8D
  FFF2A9E3  5B11              movu.b  r1, r1
  FFF2A9E5  398A01            bsr.w   sub_FFF2AB6F  ; XREF OUT: 0xFFF2AB6F:sub_FFF2AB6F
  FFF2A9E8  EF16              mov.l   r1, r6
  FFF2A9EA  396D05            bsr.w   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF2A9ED  711700            add     #0, r1, r7
  FFF2A9F0  3BD400            bne.w   loc_FFF2AAC4  ; XREF OUT: 0xFFF2AAC4:loc_FFF2AAC4
  FFF2A9F3  EF61              mov.l   r6, r1
  FFF2A9F5  39FB06            bsr.w   sub_FFF2B0F0  ; XREF OUT: 0xFFF2B0F0:sub_FFF2B0F0
  FFF2A9F8  EF61              mov.l   r6, r1
  FFF2A9FA  397306            bsr.w   sub_FFF2B06D  ; XREF OUT: 0xFFF2B06D:sub_FFF2B06D
  FFF2A9FD  6101              cmp     #0, r1
  FFF2A9FF  203C              beq.b   loc_FFF2AA3B  ; XREF OUT: 0xFFF2AA3B:loc_FFF2AA3B
  FFF2AA01  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AA07  F456              btst    #6, [r5].b
  FFF2AA09  2032              beq.b   loc_FFF2AA3B  ; XREF OUT: 0xFFF2AA3B:loc_FFF2AA3B
  FFF2AA0B  6601              mov.l   #0, r1
  FFF2AA0D  05475301          bsr.a   sub_FFF3FD54  ; XREF OUT: 0xFFF3FD54:sub_FFF3FD54
  FFF2AA11  6611              mov.l   #1, r1
  FFF2AA13  05415301          bsr.a   sub_FFF3FD54  ; XREF OUT: 0xFFF3FD54:sub_FFF3FD54
  FFF2AA17  FB224ED50000      mov.l   #byte_D54E, r2  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF2AA1D  FB12BFD30000      mov.l   #byte_D3BF, r1  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF2AA23  754324            mov.l   #24h, r3 ; '$'
  FFF2AA26  7F8F              smovf
  FFF2AA28  FB2272D50000      mov.l   #byte_D572, r2  ; XREF OUT: 0x0000D572:byte_D572
  FFF2AA2E  FB12E3D30000      mov.l   #byte_D3E3, r1  ; XREF OUT: 0x0000D3E3:byte_D3E3
  FFF2AA34  754324            mov.l   #24h, r3 ; '$'
  FFF2AA37  7F8F              smovf
  FFF2AA39  2E2C              bra.b   loc_FFF2AA65  ; XREF OUT: 0xFFF2AA65:loc_FFF2AA65
loc_FFF2AA3B:
  ; XREF IN: 0xFFF2A9FF(Code_Near_Jump), 0xFFF2AA09(Code_Near_Jump)
  FFF2AA3B  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF2AA41  5851              movu.b  [r5], r1
  FFF2AA43  05115301          bsr.a   sub_FFF3FD54  ; XREF OUT: 0xFFF3FD54:sub_FFF3FD54
  FFF2AA47  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF2AA4D  5855              movu.b  [r5], r5
  FFF2AA4F  FB12BFD30000      mov.l   #byte_D3BF, r1  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF2AA55  751524            mul     #24h, r5 ; '$'
  FFF2AA58  4B51              add     r5, r1
  FFF2AA5A  FB224ED50000      mov.l   #byte_D54E, r2  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF2AA60  754324            mov.l   #24h, r3 ; '$'
  FFF2AA63  7F8F              smovf
loc_FFF2AA65:
  ; XREF IN: 0xFFF2AA39(Code_Near_Jump)
  FFF2AA65  6611              mov.l   #1, r1
  FFF2AA67  05784001          bsr.a   sub_FFF3EADF  ; XREF OUT: 0xFFF3EADF:sub_FFF3EADF
  FFF2AA6B  05AA4401          bsr.a   sub_FFF3EF15  ; XREF OUT: 0xFFF3EF15:sub_FFF3EF15
  FFF2AA6F  05FCB703          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF2AA73  05004704          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF2AA77  057FDE03          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF2AA7B  052E96FE          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF2AA7F  05E71A01          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF2AA83  05FF1A01          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF2AA87  05211B01          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
  FFF2AA8B  2E39              bra.b   loc_FFF2AAC4  ; XREF OUT: 0xFFF2AAC4:loc_FFF2AAC4
loc_FFF2AA8D:
  ; XREF IN: 0xFFF2A9E0(Code_Near_Jump)
  FFF2AA8D  F457              btst    #7, [r5].b
  FFF2AA8F  FCDB42            scgeu.l r4
  FFF2AA92  714700            add     #0, r4, r7
  FFF2AA95  212F              bne.b   loc_FFF2AAC4  ; XREF OUT: 0xFFF2AAC4:loc_FFF2AAC4
  FFF2AA97  6601              mov.l   #0, r1
  FFF2AA99  F456              btst    #6, [r5].b
  FFF2AA9B  2014              beq.b   loc_FFF2AAAF  ; XREF OUT: 0xFFF2AAAF:loc_FFF2AAAF
  FFF2AA9D  05E35201          bsr.a   sub_FFF3FD80  ; XREF OUT: 0xFFF3FD80:sub_FFF3FD80
  FFF2AAA1  6611              mov.l   #1, r1
  FFF2AAA3  05DD5201          bsr.a   sub_FFF3FD80  ; XREF OUT: 0xFFF3FD80:sub_FFF3FD80
  FFF2AAA7  6601              mov.l   #0, r1
  FFF2AAA9  05364001          bsr.a   sub_FFF3EADF  ; XREF OUT: 0xFFF3EADF:sub_FFF3EADF
  FFF2AAAD  2E17              bra.b   loc_FFF2AAC4  ; XREF OUT: 0xFFF2AAC4:loc_FFF2AAC4
loc_FFF2AAAF:
  ; XREF IN: 0xFFF2AA9B(Code_Near_Jump)
  FFF2AAAF  05D15201          bsr.a   sub_FFF3FD80  ; XREF OUT: 0xFFF3FD80:sub_FFF3FD80
  FFF2AAB3  FB22BFD30000      mov.l   #byte_D3BF, r2  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF2AAB9  FB120CD40000      mov.l   #byte_D40C, r1  ; XREF OUT: 0x0000D40C:byte_D40C
  FFF2AABF  754324            mov.l   #24h, r3 ; '$'
  FFF2AAC2  7F8F              smovf
loc_FFF2AAC4:
  ; XREF IN: 0xFFF2A9DA(Code_Near_Jump), 0xFFF2A9F0(Code_Near_Jump), 0xFFF2AA8B(Code_Near_Jump), 0xFFF2AA95(Code_Near_Jump), 0xFFF2AAAD(Code_Near_Jump)
  FFF2AAC4  5B71              movu.b  r7, r1
  FFF2AAC6  3F6702            rtsd    #8, r6-r7
