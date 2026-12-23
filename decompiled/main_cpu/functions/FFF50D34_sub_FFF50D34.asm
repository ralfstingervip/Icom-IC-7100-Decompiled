; ============================================================================
; Function: sub_FFF50D34
; Address:  0xFFF50D34 - 0xFFF50E1C (size=232 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF50BF4 (sub_FFF50BD4) [Code_Near_Call]
;   <- 0xFFF50D07 (sub_FFF50CD1) [Code_Near_Call]
; Callees (13):
;   -> 0xFFF51CB3 (sub_FFF51CB3) [Code_Near_Call]
;   -> 0xFFF3B6CF (sub_FFF3B6A6) [Code_Near_Call]
;   -> 0xFFF4D11F (sub_FFF4D11F) [Code_Near_Call]
;   -> 0xFFF4D283 (sub_FFF4D283) [Code_Near_Call]
;   -> 0xFFF51A23 (sub_FFF51A23) [Code_Near_Call]
;   -> 0xFFF50A3E (sub_FFF50A3E) [Code_Near_Call]
;   -> 0xFFF518BD (sub_FFF518BD) [Code_Near_Call]
;   -> 0xFFF5192B (sub_FFF5192B) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF4F836 (sub_FFF4F836) [Code_Near_Call]
;   -> 0xFFF4F916 (sub_FFF4F916) [Code_Near_Call]
;   -> 0xFFF533B5 (sub_FFF533B5) [Code_Near_Call]
;   -> 0xFFF4D2B3 (sub_FFF4D2B3) [Code_Near_Jump]
; ============================================================================

sub_FFF50D34:
  ; XREF IN: 0xFFF50BF4(Code_Near_Call), 0xFFF50D07(Code_Near_Call)
  FFF50D34  7EA6              push.l  r6
  FFF50D36  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF50D3C  B94D              movu.w  0Ah[r4], r5
  FFF50D3E  75558E            cmp     #-72h, r5
  FFF50D41  1A                bne.s   loc_FFF50D4B  ; XREF OUT: 0xFFF50D4B:loc_FFF50D4B
  FFF50D42  6601              mov.l   #0, r1
  FFF50D44  396F0F            bsr.w   sub_FFF51CB3  ; XREF OUT: 0xFFF51CB3:sub_FFF51CB3
  FFF50D47  0588A9FE          bsr.a   loc_FFF3B6CF  ; XREF OUT: 0xFFF3B6CF:loc_FFF3B6CF
loc_FFF50D4B:
  ; XREF IN: 0xFFF50D41(Code_Near_Jump)
  FFF50D4B  FB62C40C0000      mov.l   #byte_CC4, r6  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50D51  5965EC            movu.b  0ECh[r6], r5
  FFF50D54  6115              cmp     #1, r5
  FFF50D56  2017              beq.b   loc_FFF50D6D  ; XREF OUT: 0xFFF50D6D:loc_FFF50D6D
  FFF50D58  6125              cmp     #2, r5
  FFF50D5A  2028              beq.b   loc_FFF50D82  ; XREF OUT: 0xFFF50D82:loc_FFF50D82
  FFF50D5C  6175              cmp     #7, r5
  FFF50D5E  205C              beq.b   loc_FFF50DBA  ; XREF OUT: 0xFFF50DBA:loc_FFF50DBA
  FFF50D60  6185              cmp     #8, r5
  FFF50D62  3A9400            beq.w   loc_FFF50DF6  ; XREF OUT: 0xFFF50DF6:loc_FFF50DF6
  FFF50D65  6195              cmp     #9, r5
  FFF50D67  3A9400            beq.w   loc_FFF50DFB  ; XREF OUT: 0xFFF50DFB:loc_FFF50DFB
  FFF50D6A  389C00            bra.w   loc_FFF50E06  ; XREF OUT: 0xFFF50E06:loc_FFF50E06
loc_FFF50D6D:
  ; XREF IN: 0xFFF50D56(Code_Near_Jump)
  FFF50D6D  B869              movu.w  2[r6], r1
  FFF50D6F  6602              mov.l   #0, r2
  FFF50D71  06C96102          add     4[r6].uw, r1
  FFF50D75  5F11              movu.w  r1, r1
  FFF50D77  05A8C3FF          bsr.a   sub_FFF4D11F  ; XREF OUT: 0xFFF4D11F:sub_FFF4D11F
  FFF50D7B  6101              cmp     #0, r1
  FFF50D7D  2015              beq.b   loc_FFF50D92  ; XREF OUT: 0xFFF50D92:loc_FFF50D92
  FFF50D7F  388700            bra.w   loc_FFF50E06  ; XREF OUT: 0xFFF50E06:loc_FFF50E06
loc_FFF50D82:
  ; XREF IN: 0xFFF50D5A(Code_Near_Jump)
  FFF50D82  B869              movu.w  2[r6], r1
  FFF50D84  06C96102          add     4[r6].uw, r1
  FFF50D88  5F11              movu.w  r1, r1
  FFF50D8A  05F9C4FF          bsr.a   sub_FFF4D283  ; XREF OUT: 0xFFF4D283:sub_FFF4D283
  FFF50D8E  6101              cmp     #0, r1
  FFF50D90  2176              bne.b   loc_FFF50E06  ; XREF OUT: 0xFFF50E06:loc_FFF50E06
loc_FFF50D92:
  ; XREF IN: 0xFFF50D7D(Code_Near_Jump)
  FFF50D92  39910C            bsr.w   sub_FFF51A23  ; XREF OUT: 0xFFF51A23:sub_FFF51A23
  FFF50D95  B365              movu.b  0Ch[r6], r5
  FFF50D97  6105              cmp     #0, r5
  FFF50D99  1E                bne.s   loc_FFF50D9F  ; XREF OUT: 0xFFF50D9F:loc_FFF50D9F
  FFF50D9A  39A4FC            bsr.w   sub_FFF50A3E  ; XREF OUT: 0xFFF50A3E:sub_FFF50A3E
  FFF50D9D  2E0C              bra.b   loc_FFF50DA9  ; XREF OUT: 0xFFF50DA9:loc_FFF50DA9
loc_FFF50D9F:
  ; XREF IN: 0xFFF50D99(Code_Near_Jump)
  FFF50D9F  B9ED              movu.w  0Eh[r6], r5
  FFF50DA1  6105              cmp     #0, r5
  FFF50DA3  1E                bne.s   loc_FFF50DA9  ; XREF OUT: 0xFFF50DA9:loc_FFF50DA9
  FFF50DA4  39190B            bsr.w   sub_FFF518BD  ; XREF OUT: 0xFFF518BD:sub_FFF518BD
  FFF50DA7  C361              mov.b   r1, [r6]
loc_FFF50DA9:
  ; XREF IN: 0xFFF50D9D(Code_Near_Jump), 0xFFF50DA3(Code_Near_Jump)
  FFF50DA9  5862              movu.b  [r6], r2
  FFF50DAB  FB12680D0000      mov.l   #byte_D68, r1  ; XREF OUT: 0x00000D68:byte_D68
  FFF50DB1  397A0B            bsr.w   sub_FFF5192B  ; XREF OUT: 0xFFF5192B:sub_FFF5192B
  FFF50DB4  05BBB1FE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF50DB8  2E4E              bra.b   loc_FFF50E06  ; XREF OUT: 0xFFF50E06:loc_FFF50E06
loc_FFF50DBA:
  ; XREF IN: 0xFFF50D5E(Code_Near_Jump)
  FFF50DBA  3984FC            bsr.w   sub_FFF50A3E  ; XREF OUT: 0xFFF50A3E:sub_FFF50A3E
  FFF50DBD  0579EAFF          bsr.a   sub_FFF4F836  ; XREF OUT: 0xFFF4F836:sub_FFF4F836
  FFF50DC1  FB421DD60000      mov.l   #byte_D61D, r4  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF50DC7  594548            movu.b  48h[r4], r5
  FFF50DCA  7635F000          or      #0F0h, r5
  FFF50DCE  C74548            mov.b   r5, 48h[r4]
  FFF50DD1  FB521DD60000      mov.l   #byte_D61D, r5  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF50DD7  7544FF            mov.l   #-1, r4
  FFF50DDA  C354              mov.b   r4, [r5]
  FFF50DDC  FB522FD60000      mov.l   #byte_D62F, r5  ; XREF OUT: 0x0000D62F:byte_D62F
  FFF50DE2  C354              mov.b   r4, [r5]
  FFF50DE4  FB5241D60000      mov.l   #byte_D641, r5  ; XREF OUT: 0x0000D641:byte_D641
  FFF50DEA  C354              mov.b   r4, [r5]
  FFF50DEC  FB5253D60000      mov.l   #byte_D653, r5  ; XREF OUT: 0x0000D653:byte_D653
  FFF50DF2  C354              mov.b   r4, [r5]
  FFF50DF4  2E12              bra.b   loc_FFF50E06  ; XREF OUT: 0xFFF50E06:loc_FFF50E06
loc_FFF50DF6:
  ; XREF IN: 0xFFF50D62(Code_Near_Jump)
  FFF50DF6  3948FC            bsr.w   sub_FFF50A3E  ; XREF OUT: 0xFFF50A3E:sub_FFF50A3E
  FFF50DF9  2E0D              bra.b   loc_FFF50E06  ; XREF OUT: 0xFFF50E06:loc_FFF50E06
loc_FFF50DFB:
  ; XREF IN: 0xFFF50D67(Code_Near_Jump)
  FFF50DFB  3943FC            bsr.w   sub_FFF50A3E  ; XREF OUT: 0xFFF50A3E:sub_FFF50A3E
  FFF50DFE  0518EBFF          bsr.a   sub_FFF4F916  ; XREF OUT: 0xFFF4F916:sub_FFF4F916
  FFF50E02  05B32500          bsr.a   sub_FFF533B5  ; XREF OUT: 0xFFF533B5:sub_FFF533B5
loc_FFF50E06:
  ; XREF IN: 0xFFF50D6A(Code_Near_Jump), 0xFFF50D7F(Code_Near_Jump), 0xFFF50D90(Code_Near_Jump), 0xFFF50DB8(Code_Near_Jump), 0xFFF50DF4(Code_Near_Jump), 0xFFF50DF9(Code_Near_Jump)
  FFF50E06  B86A              movu.w  2[r6], r2
  FFF50E08  FB12920D0000      mov.l   #byte_D92, r1  ; XREF OUT: 0x00000D92:byte_D92
  FFF50E0E  06C96202          add     4[r6].uw, r2
  FFF50E12  6613              mov.l   #1, r3
  FFF50E14  5F22              movu.w  r2, r2
  FFF50E16  7EB6              pop     r6
  FFF50E18  049BC4FF          bra.a   sub_FFF4D2B3  ; XREF OUT: 0xFFF4D2B3:sub_FFF4D2B3
