; ============================================================================
; Function: sub_FFF65FF8
; Address:  0xFFF65FF8 - 0xFFF660C9 (size=209 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1FE7D (sub_FFF1FE36) [Code_Near_Call]
;   <- 0xFFF68751 (sub_FFF68738) [Code_Near_Call]
;   <- 0xFFF6896D (sub_FFF68949) [Code_Near_Call]
;   <- 0xFFF6BCBB (sub_FFF6BC85) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3DA0B (sub_FFF3DA0B) [Code_Near_Call]
;   -> 0xFFF4F318 (sub_FFF4F318) [Code_Near_Call]
; ============================================================================

sub_FFF65FF8:
  ; XREF IN: 0xFFF1FE7D(Code_Near_Call), 0xFFF68751(Code_Near_Call), 0xFFF6896D(Code_Near_Call), 0xFFF6BCBB(Code_Near_Call)
  FFF65FF8  6E6A              pushm   r6-r10
  FFF65FFA  EF48              mov.l   r4, r8
  FFF65FFC  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF66002  5845              movu.b  [r4], r5
  FFF66004  EF16              mov.l   r1, r6
  FFF66006  EF29              mov.l   r2, r9
  FFF66008  EF37              mov.l   r3, r7
  FFF6600A  590A18            movu.b  arg_0[sp], r10
  FFF6600D  6611              mov.l   #1, r1
  FFF6600F  6135              cmp     #3, r5
  FFF66011  16                beq.s   loc_FFF66017  ; XREF OUT: 0xFFF66017:loc_FFF66017
  FFF66012  6145              cmp     #4, r5
  FFF66014  3BB200            bne.w   loc_FFF660C6  ; XREF OUT: 0xFFF660C6:loc_FFF660C6
loc_FFF66017:
  ; XREF IN: 0xFFF66011(Code_Near_Jump)
  FFF66017  FBF2B81A0000      mov.l   #byte_1AB8, r15  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF6601D  59F501            movu.b  1[r15], r5
  FFF66020  6105              cmp     #0, r5
  FFF66022  3BA400            bne.w   loc_FFF660C6  ; XREF OUT: 0xFFF660C6:loc_FFF660C6
  FFF66025  58F5              movu.b  [r15], r5
  FFF66027  6105              cmp     #0, r5
  FFF66029  3B9D00            bne.w   loc_FFF660C6  ; XREF OUT: 0xFFF660C6:loc_FFF660C6
  FFF6602C  05DF79FD          bsr.a   sub_FFF3DA0B  ; XREF OUT: 0xFFF3DA0B:sub_FFF3DA0B
  FFF66030  05E892FE          bsr.a   sub_FFF4F318  ; XREF OUT: 0xFFF4F318:sub_FFF4F318
  FFF66034  FB12AF1B0100      mov.l   #byte_11BAF, r1  ; XREF OUT: 0x00011BAF:byte_11BAF
  FFF6603A  EF62              mov.l   r6, r2
  FFF6603C  FB36FF            mov.l   #-1, r3
  FFF6603F  7F87              smovu
  FFF66041  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF66047  F05F              bclr    #7, [r5].b
  FFF66049  F056              bset    #6, [r5].b
  FFF6604B  FB120C1B0000      mov.l   #byte_1B0C, r1  ; XREF OUT: 0x00001B0C:byte_1B0C
  FFF66051  754387            mov.l   #-79h, r3
  FFF66054  754220            mov.l   #20h, r2 ; ' '
  FFF66057  7F88              sstr.b
  FFF66059  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF6605F  F9490BFFFF        mov.w   #-1, 16h[r4]
  FFF66064  FB12D91A0100      mov.l   #byte_11AD9, r1  ; XREF OUT: 0x00011AD9:byte_11AD9
  FFF6606A  754310            mov.l   #10h, r3
  FFF6606D  754220            mov.l   #20h, r2 ; ' '
  FFF66070  7F88              sstr.b
  FFF66072  FBF2B81A0000      mov.l   #byte_1AB8, r15  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF66078  7C07              btst    #0, r7
  FFF6607A  FCF9F218          bmgeu   #6, 18h[r15].b
  FFF6607E  7C08              btst    #0, r8
  FFF66080  FCF5F218          bmgeu   #5, 18h[r15].b
  FFF66084  7C0A              btst    #0, r10
  FFF66086  FCF1F218          bmgeu   #4, 18h[r15].b
  FFF6608A  A98D              mov.l   arg_4[sp], r5
  FFF6608C  5B77              movu.b  r7, r7
  FFF6608E  F1FF18            bclr    #7, 18h[r15].b
  FFF66091  E7F505            mov.l   r5, 14h[r15]
  FFF66094  F9F60700          mov.l   #0, 1Ch[r15]
  FFF66098  FB5EFFFF00        mov.l   #byte_FFFF, r5  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF6609D  6107              cmp     #0, r7
  FFF6609F  13                beq.s   loc_FFF660A2  ; XREF OUT: 0xFFF660A2:loc_FFF660A2
  FFF660A0  EF95              mov.l   r9, r5
loc_FFF660A2:
  ; XREF IN: 0xFFF6609F(Code_Near_Jump)
  FFF660A2  D7F501            mov.w   r5, 2[r15]
  FFF660A5  D7F502            mov.w   r5, 4[r15]
  FFF660A8  6605              mov.l   #0, r5
  FFF660AA  FB42941B0000      mov.l   #byte_1B94, r4  ; XREF OUT: 0x00001B94:byte_1B94
  FFF660B0  E7F504            mov.l   r5, 10h[r15]
  FFF660B3  A14D              mov.l   r5, 14h[r4]
  FFF660B5  844D              mov.b   r5, 11h[r4]
  FFF660B7  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF660BD  F056              bset    #6, [r5].b
  FFF660BF  F054              bset    #4, [r5].b
  FFF660C1  F8F501            mov.w   #1, [r15]
  FFF660C4  6601              mov.l   #0, r1
loc_FFF660C6:
  ; XREF IN: 0xFFF66014(Code_Near_Jump), 0xFFF66022(Code_Near_Jump), 0xFFF66029(Code_Near_Jump)
  FFF660C6  3F6A05            rtsd    #14h, r6-r10
