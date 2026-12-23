; ============================================================================
; Function: sub_FFF03691
; Address:  0xFFF03691 - 0xFFF03742 (size=177 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF24568 (sub_FFF24568) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF047C3 (sub_FFF047C3) [Code_Near_Call]
;   -> 0xFFF04789 (sub_FFF04789) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF03691:
  ; XREF IN: 0xFFF7FABC(Data_Offset)
  FFF03691  05D70E02          bsr.a   sub_FFF24568  ; XREF OUT: 0xFFF24568:sub_FFF24568
  FFF03695  6101              cmp     #0, r1
  FFF03697  1B                bne.s   loc_FFF0369A  ; XREF OUT: 0xFFF0369A:loc_FFF0369A
  FFF03698  2E16              bra.b   loc_FFF036AE  ; XREF OUT: 0xFFF036AE:loc_FFF036AE
loc_FFF0369A:
  ; XREF IN: 0xFFF03697(Code_Near_Jump)
  FFF0369A  FB22AE36F0FF      mov.l   #loc_FFF036AE, r2  ; XREF OUT: 0xFFF036AE:loc_FFF036AE
  FFF036A0  6604              mov.l   #0, r4
  FFF036A2  754325            mov.l   #25h, r3 ; '%'
  FFF036A5  EF21              mov.l   r2, r1
  FFF036A7  05A9B501          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF036AB  6601              mov.l   #0, r1
  FFF036AD  02                rts
loc_FFF036AE:
  ; XREF IN: 0xFFF03698(Code_Near_Jump), 0xFFF0369A(Data_Offset)
  FFF036AE  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF036B4  5DF302            movu.w  4[r15], r3
  FFF036B7  FB5241CCF7FF      mov.l   #unk_FFF7CC41, r5  ; XREF OUT: 0xFFF7CC41:unk_FFF7CC41
  FFF036BD  6C33              shll    #3, r3
  FFF036BF  FEC351            movu.b  [r3, r5], r1
  FFF036C2  6101              cmp     #0, r1
  FFF036C4  3A7B00            beq.w   loc_FFF0373F  ; XREF OUT: 0xFFF0373F:loc_FFF0373F
  FFF036C7  FB42F1880000      mov.l   #byte_88F1, r4  ; XREF OUT: 0x000088F1:byte_88F1
  FFF036CD  5845              movu.b  [r4], r5
  FFF036CF  6105              cmp     #0, r5
  FFF036D1  2038              beq.b   loc_FFF03709  ; XREF OUT: 0xFFF03709:loc_FFF03709
  FFF036D3  755115            cmp     #15h, r1
  FFF036D6  201B              beq.b   loc_FFF036F1  ; XREF OUT: 0xFFF036F1:loc_FFF036F1
  FFF036D8  6151              cmp     #5, r1
  FFF036DA  201C              beq.b   loc_FFF036F6  ; XREF OUT: 0xFFF036F6:loc_FFF036F6
  FFF036DC  6171              cmp     #7, r1
  FFF036DE  201C              beq.b   loc_FFF036FA  ; XREF OUT: 0xFFF036FA:loc_FFF036FA
  FFF036E0  755118            cmp     #18h, r1
  FFF036E3  201B              beq.b   loc_FFF036FE  ; XREF OUT: 0xFFF036FE:loc_FFF036FE
  FFF036E5  75511A            cmp     #1Ah, r1
  FFF036E8  201A              beq.b   loc_FFF03702  ; XREF OUT: 0xFFF03702:loc_FFF03702
  FFF036EA  75511C            cmp     #1Ch, r1
  FFF036ED  2019              beq.b   loc_FFF03706  ; XREF OUT: 0xFFF03706:loc_FFF03706
  FFF036EF  2E1A              bra.b   loc_FFF03709  ; XREF OUT: 0xFFF03709:loc_FFF03709
loc_FFF036F1:
  ; XREF IN: 0xFFF036D6(Code_Near_Jump)
  FFF036F1  754116            mov.l   #16h, r1
  FFF036F4  2E15              bra.b   loc_FFF03709  ; XREF OUT: 0xFFF03709:loc_FFF03709
loc_FFF036F6:
  ; XREF IN: 0xFFF036DA(Code_Near_Jump)
  FFF036F6  6661              mov.l   #6, r1
  FFF036F8  2E11              bra.b   loc_FFF03709  ; XREF OUT: 0xFFF03709:loc_FFF03709
loc_FFF036FA:
  ; XREF IN: 0xFFF036DE(Code_Near_Jump)
  FFF036FA  6681              mov.l   #8, r1
  FFF036FC  2E0D              bra.b   loc_FFF03709  ; XREF OUT: 0xFFF03709:loc_FFF03709
loc_FFF036FE:
  ; XREF IN: 0xFFF036E3(Code_Near_Jump)
  FFF036FE  754119            mov.l   #19h, r1
  FFF03701  08                bra.s   loc_FFF03709  ; XREF OUT: 0xFFF03709:loc_FFF03709
loc_FFF03702:
  ; XREF IN: 0xFFF036E8(Code_Near_Jump)
  FFF03702  75411B            mov.l   #1Bh, r1
  FFF03705  0C                bra.s   loc_FFF03709  ; XREF OUT: 0xFFF03709:loc_FFF03709
loc_FFF03706:
  ; XREF IN: 0xFFF036ED(Code_Near_Jump)
  FFF03706  75411D            mov.l   #1Dh, r1
loc_FFF03709:
  ; XREF IN: 0xFFF036D1(Code_Near_Jump), 0xFFF036EF(Code_Near_Jump), 0xFFF036F4(Code_Near_Jump), 0xFFF036F8(Code_Near_Jump), 0xFFF036FC(Code_Near_Jump), 0xFFF03701(Code_Near_Jump), 0xFFF03705(Code_Near_Jump)
  FFF03709  FB42F2880000      mov.l   #byte_88F2, r4  ; XREF OUT: 0x000088F2:byte_88F2
  FFF0370F  5845              movu.b  [r4], r5
  FFF03711  6105              cmp     #0, r5
  FFF03713  2012              beq.b   loc_FFF03725  ; XREF OUT: 0xFFF03725:loc_FFF03725
  FFF03715  755115            cmp     #15h, r1
  FFF03718  16                beq.s   loc_FFF0371E  ; XREF OUT: 0xFFF0371E:loc_FFF0371E
  FFF03719  755118            cmp     #18h, r1
  FFF0371C  16                beq.s   loc_FFF03722  ; XREF OUT: 0xFFF03722:loc_FFF03722
  FFF0371D  08                bra.s   loc_FFF03725  ; XREF OUT: 0xFFF03725:loc_FFF03725
loc_FFF0371E:
  ; XREF IN: 0xFFF03718(Code_Near_Jump)
  FFF0371E  754116            mov.l   #16h, r1
  FFF03721  0C                bra.s   loc_FFF03725  ; XREF OUT: 0xFFF03725:loc_FFF03725
loc_FFF03722:
  ; XREF IN: 0xFFF0371C(Code_Near_Jump)
  FFF03722  754119            mov.l   #19h, r1
loc_FFF03725:
  ; XREF IN: 0xFFF03713(Code_Near_Jump), 0xFFF0371D(Code_Near_Jump), 0xFFF03721(Code_Near_Jump)
  FFF03725  6602              mov.l   #0, r2
  FFF03727  399C10            bsr.w   sub_FFF047C3  ; XREF OUT: 0xFFF047C3:sub_FFF047C3
  FFF0372A  395F10            bsr.w   sub_FFF04789  ; XREF OUT: 0xFFF04789:sub_FFF04789
  FFF0372D  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03733  59F50D            movu.b  0Dh[r15], r5
  FFF03736  6105              cmp     #0, r5
  FFF03738  1F                bne.s   loc_FFF0373F  ; XREF OUT: 0xFFF0373F:loc_FFF0373F
  FFF03739  66F1              mov.l   #0Fh, r1
  FFF0373B  05952400          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF0373F:
  ; XREF IN: 0xFFF036C4(Code_Near_Jump), 0xFFF03738(Code_Near_Jump)
  FFF0373F  6601              mov.l   #0, r1
  FFF03741  02                rts
