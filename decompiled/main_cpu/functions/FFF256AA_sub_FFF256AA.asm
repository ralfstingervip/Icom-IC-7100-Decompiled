; ============================================================================
; Function: sub_FFF256AA
; Address:  0xFFF256AA - 0xFFF2571E (size=116 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2664A (sub_FFF2652E) [Code_Near_Call]
; ============================================================================

sub_FFF256AA:
  ; XREF IN: 0xFFF2664A(Code_Near_Call)
  FFF256AA  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF256B0  5855              movu.b  [r5], r5
  FFF256B2  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF256B8  751524            mul     #24h, r5 ; '$'
  FFF256BB  4B54              add     r5, r4
  FFF256BD  B145              movu.b  4[r4], r5
  FFF256BF  6845              shlr    #4, r5
  FFF256C1  5B55              movu.b  r5, r5
  FFF256C3  6105              cmp     #0, r5
  FFF256C5  200C              beq.b   loc_FFF256D1  ; XREF OUT: 0xFFF256D1:loc_FFF256D1
  FFF256C7  6115              cmp     #1, r5
  FFF256C9  201B              beq.b   loc_FFF256E4  ; XREF OUT: 0xFFF256E4:loc_FFF256E4
  FFF256CB  6125              cmp     #2, r5
  FFF256CD  201A              beq.b   loc_FFF256E7  ; XREF OUT: 0xFFF256E7:loc_FFF256E7
  FFF256CF  2E1B              bra.b   loc_FFF256EA  ; XREF OUT: 0xFFF256EA:loc_FFF256EA
loc_FFF256D1:
  ; XREF IN: 0xFFF256C5(Code_Near_Jump)
  FFF256D1  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF256D7  B04D              movu.b  1[r4], r5
  FFF256D9  6613              mov.l   #1, r3
  FFF256DB  64F5              and     #0Fh, r5
  FFF256DD  6195              cmp     #9, r5
  FFF256DF  210D              bne.b   loc_FFF256EC  ; XREF OUT: 0xFFF256EC:loc_FFF256EC
  FFF256E1  6643              mov.l   #4, r3
  FFF256E3  09                bra.s   loc_FFF256EC  ; XREF OUT: 0xFFF256EC:loc_FFF256EC
loc_FFF256E4:
  ; XREF IN: 0xFFF256C9(Code_Near_Jump)
  FFF256E4  6623              mov.l   #2, r3
  FFF256E6  0E                bra.s   loc_FFF256EC  ; XREF OUT: 0xFFF256EC:loc_FFF256EC
loc_FFF256E7:
  ; XREF IN: 0xFFF256CD(Code_Near_Jump)
  FFF256E7  6633              mov.l   #3, r3
  FFF256E9  0B                bra.s   loc_FFF256EC  ; XREF OUT: 0xFFF256EC:loc_FFF256EC
loc_FFF256EA:
  ; XREF IN: 0xFFF256CF(Code_Near_Jump)
  FFF256EA  6603              mov.l   #0, r3
loc_FFF256EC:
  ; XREF IN: 0xFFF256DF(Code_Near_Jump), 0xFFF256E3(Code_Near_Jump), 0xFFF256E6(Code_Near_Jump), 0xFFF256E9(Code_Near_Jump)
  FFF256EC  5B11              movu.b  r1, r1
  FFF256EE  FB22F0B10000      mov.l   #byte_B1F0, r2  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF256F4  6101              cmp     #0, r1
  FFF256F6  2116              bne.b   loc_FFF2570C  ; XREF OUT: 0xFFF2570C:loc_FFF2570C
  FFF256F8  F12751            bset    #7, 51h[r2].b
  FFF256FB  592451            movu.b  51h[r2], r4
  FFF256FE  6473              and     #7, r3
  FFF25700  76248F00          and     #8Fh, r4
  FFF25704  6C43              shll    #4, r3
  FFF25706  5734              or      r3, r4
  FFF25708  C72451            mov.b   r4, 51h[r2]
  FFF2570B  02                rts
loc_FFF2570C:
  ; XREF IN: 0xFFF256F6(Code_Near_Jump)
  FFF2570C  F1222F            bset    #2, 2Fh[r2].b
  FFF2570F  59242F            movu.b  2Fh[r2], r4
  FFF25712  6433              and     #3, r3
  FFF25714  7624FC00          and     #0FCh, r4
  FFF25718  5734              or      r3, r4
  FFF2571A  C7242F            mov.b   r4, 2Fh[r2]
  FFF2571D  02                rts
