; ============================================================================
; Function: sub_FFF04829
; Address:  0xFFF04829 - 0xFFF04A01 (size=472 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF03CD1 (sub_FFF039D9) [Code_Near_Call]
;   <- 0xFFF047E6 (sub_FFF047D4) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF3F28A (sub_FFF3F28A) [Code_Near_Call]
;   -> 0xFFF3F511 (sub_FFF3F511) [Code_Near_Call]
;   -> 0xFFF366B6 (sub_FFF366B6) [Code_Near_Call]
;   -> 0xFFF18603 (sub_FFF18603) [Code_Near_Call]
;   -> 0xFFF04812 (sub_FFF04812) [Code_Near_Call]
;   -> 0xFFF359A8 (sub_FFF359A8) [Code_Near_Call]
; ============================================================================

sub_FFF04829:
  ; XREF IN: 0xFFF03CD1(Code_Near_Call), 0xFFF047E6(Code_Near_Call)
  FFF04829  6E68              pushm   r6-r8
  FFF0482B  5B15              movu.b  r1, r5
  FFF0482D  FB724071F9FF      mov.l   #unk_FFF97140, r7  ; XREF OUT: 0xFFF97140:unk_FFF97140
  FFF04833  6355              mul     #5, r5
  FFF04835  4B57              add     r5, r7
  FFF04837  B175              movu.b  4[r7], r5
  FFF04839  FB424C82F8FF      mov.l   #unk_FFF8824C, r4  ; XREF OUT: 0xFFF8824C:unk_FFF8824C
  FFF0483F  6845              shlr    #4, r5
  FFF04841  5B55              movu.b  r5, r5
  FFF04843  FED543            movu.w  [r5, r4], r3
  FFF04846  5875              movu.b  [r7], r5
  FFF04848  FB82102C0000      mov.l   #byte_2C10, r8  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0484E  6825              shlr    #2, r5
  FFF04850  D78305            mov.w   r3, 0Ah[r8]
  FFF04853  FB3228D0F7FF      mov.l   #unk_FFF7D028, r3  ; XREF OUT: 0xFFF7D028:unk_FFF7D028
  FFF04859  5B55              movu.b  r5, r5
  FFF0485B  FE6534            mov.l   [r5, r3], r4
  FFF0485E  FB32BFD30000      mov.l   #byte_D3BF, r3  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF04864  E334              mov.l   r4, [r3]
  FFF04866  B07C              movu.b  1[r7], r4
  FFF04868  B135              movu.b  4[r3], r5
  FFF0486A  6844              shlr    #4, r4
  FFF0486C  7625F000          and     #0F0h, r5
  FFF04870  64F4              and     #0Fh, r4
  FFF04872  5745              or      r4, r5
  FFF04874  8135              mov.b   r5, 4[r3]
  FFF04876  6611              mov.l   #1, r1
  FFF04878  0512AA03          bsr.a   sub_FFF3F28A  ; XREF OUT: 0xFFF3F28A:sub_FFF3F28A
  FFF0487C  0595AC03          bsr.a   sub_FFF3F511  ; XREF OUT: 0xFFF3F511:sub_FFF3F511
  FFF04880  B07D              movu.b  1[r7], r5
  FFF04882  6DC5              shll    #1Ch, r5
  FFF04884  69E5              shlr    #1Eh, r5
  FFF04886  5B51              movu.b  r5, r1
  FFF04888  052E1E03          bsr.a   sub_FFF366B6  ; XREF OUT: 0xFFF366B6:sub_FFF366B6
  FFF0488C  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF04892  5845              movu.b  [r4], r5
  FFF04894  FB323671F9FF      mov.l   #unk_FFF97136, r3  ; XREF OUT: 0xFFF97136:unk_FFF97136
  FFF0489A  7635F600          or      #0F6h, r5
  FFF0489E  C345              mov.b   r5, [r4]
  FFF048A0  B0F5              movu.b  2[r7], r5
  FFF048A2  6865              shlr    #6, r5
  FFF048A4  5B55              movu.b  r5, r5
  FFF048A6  FEC531            movu.b  [r5, r3], r1
  FFF048A9  055A3D01          bsr.a   sub_FFF18603  ; XREF OUT: 0xFFF18603:sub_FFF18603
  FFF048AD  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF048B3  F046              bset    #6, [r4].b
  FFF048B5  FB42E8D50000      mov.l   #byte_D5E8, r4  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF048BB  5842              movu.b  [r4], r2
  FFF048BD  B0F1              movu.b  2[r7], r1
  FFF048BF  FB52DE73F8FF      mov.l   #unk_FFF873DE, r5  ; XREF OUT: 0xFFF873DE:unk_FFF873DE
  FFF048C5  6C42              shll    #4, r2
  FFF048C7  FEC252            movu.b  [r2, r5], r2
  FFF048CA  FDDA15            shll    #1Ah, r1, r5
  FFF048CD  69D5              shlr    #1Dh, r5
  FFF048CF  FBF2BCD50000      mov.l   #byte_D5BC, r15  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF048D5  5B55              movu.b  r5, r5
  FFF048D7  58F3              movu.b  [r15], r3
  FFF048D9  6115              cmp     #1, r5
  FFF048DB  2018              beq.b   loc_FFF048F3  ; XREF OUT: 0xFFF048F3:loc_FFF048F3
  FFF048DD  6125              cmp     #2, r5
  FFF048DF  2018              beq.b   loc_FFF048F7  ; XREF OUT: 0xFFF048F7:loc_FFF048F7
  FFF048E1  6135              cmp     #3, r5
  FFF048E3  201F              beq.b   loc_FFF04902  ; XREF OUT: 0xFFF04902:loc_FFF04902
  FFF048E5  6145              cmp     #4, r5
  FFF048E7  2026              beq.b   loc_FFF0490D  ; XREF OUT: 0xFFF0490D:loc_FFF0490D
  FFF048E9  6155              cmp     #5, r5
  FFF048EB  202C              beq.b   loc_FFF04917  ; XREF OUT: 0xFFF04917:loc_FFF04917
  FFF048ED  6165              cmp     #6, r5
  FFF048EF  202C              beq.b   loc_FFF0491B  ; XREF OUT: 0xFFF0491B:loc_FFF0491B
  FFF048F1  2E2D              bra.b   loc_FFF0491E  ; XREF OUT: 0xFFF0491E:loc_FFF0491E
loc_FFF048F3:
  ; XREF IN: 0xFFF048DB(Code_Near_Jump)
  FFF048F3  6603              mov.l   #0, r3
  FFF048F5  2E29              bra.b   loc_FFF0491E  ; XREF OUT: 0xFFF0491E:loc_FFF0491E
loc_FFF048F7:
  ; XREF IN: 0xFFF048DF(Code_Near_Jump)
  FFF048F7  FB526BD40000      mov.l   #byte_D46B, r5  ; XREF OUT: 0x0000D46B:byte_D46B
  FFF048FD  FEC253            movu.b  [r2, r5], r3
  FFF04900  2E1E              bra.b   loc_FFF0491E  ; XREF OUT: 0xFFF0491E:loc_FFF0491E
loc_FFF04902:
  ; XREF IN: 0xFFF048E3(Code_Near_Jump)
  FFF04902  FB5275D40000      mov.l   #byte_D475, r5  ; XREF OUT: 0x0000D475:byte_D475
  FFF04908  FEC253            movu.b  [r2, r5], r3
  FFF0490B  2E13              bra.b   loc_FFF0491E  ; XREF OUT: 0xFFF0491E:loc_FFF0491E
loc_FFF0490D:
  ; XREF IN: 0xFFF048E7(Code_Near_Jump)
  FFF0490D  FB527AD40000      mov.l   #byte_D47A, r5  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF04913  FEC253            movu.b  [r2, r5], r3
  FFF04916  08                bra.s   loc_FFF0491E  ; XREF OUT: 0xFFF0491E:loc_FFF0491E
loc_FFF04917:
  ; XREF IN: 0xFFF048EB(Code_Near_Jump)
  FFF04917  754367            mov.l   #67h, r3 ; 'g'
  FFF0491A  0C                bra.s   loc_FFF0491E  ; XREF OUT: 0xFFF0491E:loc_FFF0491E
loc_FFF0491B:
  ; XREF IN: 0xFFF048EF(Code_Near_Jump)
  FFF0491B  7543FF            mov.l   #-1, r3
loc_FFF0491E:
  ; XREF IN: 0xFFF048F1(Code_Near_Jump), 0xFFF048F5(Code_Near_Jump), 0xFFF04900(Code_Near_Jump), 0xFFF0490B(Code_Near_Jump), 0xFFF04916(Code_Near_Jump), 0xFFF0491A(Code_Near_Jump)
  FFF0491E  6471              and     #7, r1
  FFF04920  C3F3              mov.b   r3, [r15]
  FFF04922  6101              cmp     #0, r1
  FFF04924  2013              beq.b   loc_FFF04937  ; XREF OUT: 0xFFF04937:loc_FFF04937
  FFF04926  FB523971F9FF      mov.l   #unk_FFF97139, r5  ; XREF OUT: 0xFFF97139:unk_FFF97139
  FFF0492C  FEC153            movu.b  [r1, r5], r3
  FFF0492F  FB52FA880000      mov.l   #byte_88FA, r5  ; XREF OUT: 0x000088FA:byte_88FA
  FFF04935  C353              mov.b   r3, [r5]
loc_FFF04937:
  ; XREF IN: 0xFFF04924(Code_Near_Jump)
  FFF04937  FB523BAA0000      mov.l   #byte_AA3B, r5  ; XREF OUT: 0x0000AA3B:byte_AA3B
  FFF0493D  5856              movu.b  [r5], r6
  FFF0493F  B0FD              movu.b  3[r7], r5
  FFF04941  6865              shlr    #6, r5
  FFF04943  5B55              movu.b  r5, r5
  FFF04945  6115              cmp     #1, r5
  FFF04947  11                beq.s   loc_FFF04950  ; XREF OUT: 0xFFF04950:loc_FFF04950
  FFF04948  6125              cmp     #2, r5
  FFF0494A  11                beq.s   loc_FFF04953  ; XREF OUT: 0xFFF04953:loc_FFF04953
  FFF0494B  6135              cmp     #3, r5
  FFF0494D  12                beq.s   loc_FFF04957  ; XREF OUT: 0xFFF04957:loc_FFF04957
  FFF0494E  2E0C              bra.b   loc_FFF0495A  ; XREF OUT: 0xFFF0495A:loc_FFF0495A
loc_FFF04950:
  ; XREF IN: 0xFFF04947(Code_Near_Jump)
  FFF04950  6606              mov.l   #0, r6
  FFF04952  08                bra.s   loc_FFF0495A  ; XREF OUT: 0xFFF0495A:loc_FFF0495A
loc_FFF04953:
  ; XREF IN: 0xFFF0494A(Code_Near_Jump)
  FFF04953  7546FF            mov.l   #-1, r6
  FFF04956  0C                bra.s   loc_FFF0495A  ; XREF OUT: 0xFFF0495A:loc_FFF0495A
loc_FFF04957:
  ; XREF IN: 0xFFF0494D(Code_Near_Jump)
  FFF04957  754666            mov.l   #66h, r6 ; 'f'
loc_FFF0495A:
  ; XREF IN: 0xFFF0494E(Code_Near_Jump), 0xFFF04952(Code_Near_Jump), 0xFFF04956(Code_Near_Jump)
  FFF0495A  5D8502            movu.w  4[r8], r5
  FFF0495D  61D5              cmp     #0Dh, r5
  FFF0495F  2924              blt.b   loc_FFF04983  ; XREF OUT: 0xFFF04983:loc_FFF04983
  FFF04961  755510            cmp     #10h, r5
  FFF04964  2A1F              bgt.b   loc_FFF04983  ; XREF OUT: 0xFFF04983:loc_FFF04983
  FFF04966  754112            mov.l   #12h, r1
  FFF04969  61E5              cmp     #0Eh, r5
  FFF0496B  2A05              bgt.b   loc_FFF04970  ; XREF OUT: 0xFFF04970:loc_FFF04970
  FFF0496D  754116            mov.l   #16h, r1
loc_FFF04970:
  ; XREF IN: 0xFFF0496B(Code_Near_Jump)
  FFF04970  FB52202C0000      mov.l   #byte_2C20, r5  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04976  C351              mov.b   r1, [r5]
  FFF04978  399AFE            bsr.w   sub_FFF04812  ; XREF OUT: 0xFFF04812:sub_FFF04812
  FFF0497B  FB52202C0000      mov.l   #byte_2C20, r5  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04981  8059              mov.b   r1, 1[r5]
loc_FFF04983:
  ; XREF IN: 0xFFF0495F(Code_Near_Jump), 0xFFF04964(Code_Near_Jump)
  FFF04983  FB42F4880000      mov.l   #byte_88F4, r4  ; XREF OUT: 0x000088F4:byte_88F4
  FFF04989  C346              mov.b   r6, [r4]
  FFF0498B  F57403            btst    #4, 3[r7].b
  FFF0498E  200D              beq.b   loc_FFF0499B  ; XREF OUT: 0xFFF0499B:loc_FFF0499B
  FFF04990  FB42FB880000      mov.l   #byte_88FB, r4  ; XREF OUT: 0x000088FB:byte_88FB
  FFF04996  F84400            mov.b   #0, [r4]
  FFF04999  2E12              bra.b   loc_FFF049AB  ; XREF OUT: 0xFFF049AB:loc_FFF049AB
loc_FFF0499B:
  ; XREF IN: 0xFFF0498E(Code_Near_Jump)
  FFF0499B  FB4255D40000      mov.l   #byte_D455, r4  ; XREF OUT: 0x0000D455:byte_D455
  FFF049A1  B2C5              movu.b  0Ah[r4], r5
  FFF049A3  FB42FB880000      mov.l   #byte_88FB, r4  ; XREF OUT: 0x000088FB:byte_88FB
  FFF049A9  C345              mov.b   r5, [r4]
loc_FFF049AB:
  ; XREF IN: 0xFFF04999(Code_Near_Jump)
  FFF049AB  B175              movu.b  4[r7], r5
  FFF049AD  FB427ADA0000      mov.l   #byte_DA7A, r4  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF049B3  6DC5              shll    #1Ch, r5
  FFF049B5  69E5              shlr    #1Eh, r5
  FFF049B7  F57203            btst    #2, 3[r7].b
  FFF049BA  FCFD4201          bmgeu   #7, 1[r4].b
  FFF049BE  5B51              movu.b  r5, r1
  FFF049C0  05E80F03          bsr.a   sub_FFF359A8  ; XREF OUT: 0xFFF359A8:sub_FFF359A8
  FFF049C4  5D8502            movu.w  4[r8], r5
  FFF049C7  6115              cmp     #1, r5
  FFF049C9  2910              blt.b   loc_FFF049D9  ; XREF OUT: 0xFFF049D9:loc_FFF049D9
  FFF049CB  61B5              cmp     #0Bh, r5
  FFF049CD  2A0C              bgt.b   loc_FFF049D9  ; XREF OUT: 0xFFF049D9:loc_FFF049D9
  FFF049CF  FB42F9880000      mov.l   #byte_88F9, r4  ; XREF OUT: 0x000088F9:byte_88F9
  FFF049D5  F84401            mov.b   #1, [r4]
  FFF049D8  0A                bra.s   loc_FFF049E2  ; XREF OUT: 0xFFF049E2:loc_FFF049E2
loc_FFF049D9:
  ; XREF IN: 0xFFF049C9(Code_Near_Jump), 0xFFF049CD(Code_Near_Jump)
  FFF049D9  FB42F9880000      mov.l   #byte_88F9, r4  ; XREF OUT: 0x000088F9:byte_88F9
  FFF049DF  F84400            mov.b   #0, [r4]
loc_FFF049E2:
  ; XREF IN: 0xFFF049D8(Code_Near_Jump)
  FFF049E2  F57503            btst    #5, 3[r7].b
  FFF049E5  FCDB52            scgeu.l r5
  FFF049E8  FB42F5880000      mov.l   #byte_88F5, r4  ; XREF OUT: 0x000088F5:byte_88F5
  FFF049EE  C345              mov.b   r5, [r4]
  FFF049F0  F57303            btst    #3, 3[r7].b
  FFF049F3  FCDB52            scgeu.l r5
  FFF049F6  FB42F6880000      mov.l   #byte_88F6, r4  ; XREF OUT: 0x000088F6:byte_88F6
  FFF049FC  C345              mov.b   r5, [r4]
  FFF049FE  3F6803            rtsd    #0Ch, r6-r8
