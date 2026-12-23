; ============================================================================
; Function: sub_FFF37ACF
; Address:  0xFFF37ACF - 0xFFF37ADE (size=184 bytes, chunks=2)
; Callees (3):
;   -> 0xFFF4C36D (sub_FFF4C36D) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF37ACF..0xFFF37ADE ---
sub_FFF37ACF:
  ; XREF IN: 0xFFF7FED8(Data_Offset)
  FFF37ACF  FB422BB6F9FF      mov.l   #unk_FFF9B62B, r4  ; XREF OUT: 0xFFF9B62B:unk_FFF9B62B
  FFF37AD5  5B15              movu.b  r1, r5
  FFF37AD7  FEC541            movu.b  [r5, r4], r1
  FFF37ADA  043C4501          bra.a   loc_FFF4C016  ; XREF OUT: 0xFFF4C016:loc_FFF4C016
; --- Chunk 0xFFF4C016..0xFFF4C0BF ---
loc_FFF4C016:
  ; XREF IN: 0xFFF37ADA(Code_Near_Jump)
  FFF4C016  7EA6              push.l  r6
  FFF4C018  FB32FA390000      mov.l   #byte_39FA, r3  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C01E  593497            movu.b  97h[r3], r4
  FFF4C021  FB524ED3F8FF      mov.l   #unk_FFF8D34E, r5  ; XREF OUT: 0xFFF8D34E:unk_FFF8D34E
  FFF4C027  6C14              shll    #1, r4
  FFF4C029  5B11              movu.b  r1, r1
  FFF4C02B  4B45              add     r4, r5
  FFF4C02D  75512C            cmp     #2Ch, r1 ; ','
  FFF4C030  2013              beq.b   loc_FFF4C043  ; XREF OUT: 0xFFF4C043:loc_FFF4C043
  FFF4C032  75512D            cmp     #2Dh, r1 ; '-'
  FFF4C035  2014              beq.b   loc_FFF4C049  ; XREF OUT: 0xFFF4C049:loc_FFF4C049
  FFF4C037  75512E            cmp     #2Eh, r1 ; '.'
  FFF4C03A  2033              beq.b   loc_FFF4C06D  ; XREF OUT: 0xFFF4C06D:loc_FFF4C06D
  FFF4C03C  75512F            cmp     #2Fh, r1 ; '/'
  FFF4C03F  2037              beq.b   loc_FFF4C076  ; XREF OUT: 0xFFF4C076:loc_FFF4C076
  FFF4C041  2E46              bra.b   loc_FFF4C087  ; XREF OUT: 0xFFF4C087:loc_FFF4C087
loc_FFF4C043:
  ; XREF IN: 0xFFF4C030(Code_Near_Jump)
  FFF4C043  F457              btst    #7, [r5].b
  FFF4C045  FCDB52            scgeu.l r5
  FFF4C048  0E                bra.s   loc_FFF4C04E  ; XREF OUT: 0xFFF4C04E:loc_FFF4C04E
loc_FFF4C049:
  ; XREF IN: 0xFFF4C035(Code_Near_Jump)
  FFF4C049  F456              btst    #6, [r5].b
  FFF4C04B  FCDB52            scgeu.l r5
loc_FFF4C04E:
  ; XREF IN: 0xFFF4C048(Code_Near_Jump)
  FFF4C04E  FB32FA390000      mov.l   #byte_39FA, r3  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C054  EF56              mov.l   r5, r6
  FFF4C056  593597            movu.b  97h[r3], r5
  FFF4C059  6155              cmp     #5, r5
  FFF4C05B  202E              beq.b   loc_FFF4C089  ; XREF OUT: 0xFFF4C089:loc_FFF4C089
  FFF4C05D  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF4C063  5A45B105          movu.b  5B1h[r4], r5
  FFF4C067  6105              cmp     #0, r5
  FFF4C069  211E              bne.b   loc_FFF4C087  ; XREF OUT: 0xFFF4C087:loc_FFF4C087
  FFF4C06B  2E1E              bra.b   loc_FFF4C089  ; XREF OUT: 0xFFF4C089:loc_FFF4C089
loc_FFF4C06D:
  ; XREF IN: 0xFFF4C03A(Code_Near_Jump)
  FFF4C06D  6616              mov.l   #1, r6
  FFF4C06F  F455              btst    #5, [r5].b
  FFF4C071  2118              bne.b   loc_FFF4C089  ; XREF OUT: 0xFFF4C089:loc_FFF4C089
  FFF4C073  6601              mov.l   #0, r1
  FFF4C075  09                bra.s   loc_FFF4C07E  ; XREF OUT: 0xFFF4C07E:loc_FFF4C07E
loc_FFF4C076:
  ; XREF IN: 0xFFF4C03F(Code_Near_Jump)
  FFF4C076  6616              mov.l   #1, r6
  FFF4C078  F454              btst    #4, [r5].b
  FFF4C07A  210F              bne.b   loc_FFF4C089  ; XREF OUT: 0xFFF4C089:loc_FFF4C089
  FFF4C07C  6611              mov.l   #1, r1
loc_FFF4C07E:
  ; XREF IN: 0xFFF4C075(Code_Near_Jump)
  FFF4C07E  593297            movu.b  97h[r3], r2
  FFF4C081  39EC02            bsr.w   sub_FFF4C36D  ; XREF OUT: 0xFFF4C36D:sub_FFF4C36D
  FFF4C084  EF16              mov.l   r1, r6
  FFF4C086  0B                bra.s   loc_FFF4C089  ; XREF OUT: 0xFFF4C089:loc_FFF4C089
loc_FFF4C087:
  ; XREF IN: 0xFFF4C041(Code_Near_Jump), 0xFFF4C069(Code_Near_Jump)
  FFF4C087  6616              mov.l   #1, r6
loc_FFF4C089:
  ; XREF IN: 0xFFF4C05B(Code_Near_Jump), 0xFFF4C06B(Code_Near_Jump), 0xFFF4C071(Code_Near_Jump), 0xFFF4C07A(Code_Near_Jump), 0xFFF4C086(Code_Near_Jump)
  FFF4C089  05AB28FF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4C08D  058529FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4C091  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF4C097  F456              btst    #6, [r5].b
  FFF4C099  2110              bne.b   loc_FFF4C0A9  ; XREF OUT: 0xFFF4C0A9:loc_FFF4C0A9
  FFF4C09B  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4C0A1  B14D              movu.b  5[r4], r5
  FFF4C0A3  FD74C506          tst     #6, r5
  FFF4C0A7  2113              bne.b   loc_FFF4C0BA  ; XREF OUT: 0xFFF4C0BA:loc_FFF4C0BA
loc_FFF4C0A9:
  ; XREF IN: 0xFFF4C099(Code_Near_Jump)
  FFF4C0A9  FB32FA390000      mov.l   #byte_39FA, r3  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C0AF  593597            movu.b  97h[r3], r5
  FFF4C0B2  6115              cmp     #1, r5
  FFF4C0B4  14                beq.s   loc_FFF4C0B8  ; XREF OUT: 0xFFF4C0B8:loc_FFF4C0B8
  FFF4C0B5  6125              cmp     #2, r5
  FFF4C0B7  1B                bne.s   loc_FFF4C0BA  ; XREF OUT: 0xFFF4C0BA:loc_FFF4C0BA
loc_FFF4C0B8:
  ; XREF IN: 0xFFF4C0B4(Code_Near_Jump)
  FFF4C0B8  6616              mov.l   #1, r6
loc_FFF4C0BA:
  ; XREF IN: 0xFFF4C0A7(Code_Near_Jump), 0xFFF4C0B7(Code_Near_Jump)
  FFF4C0BA  5B61              movu.b  r6, r1
  FFF4C0BC  3F6601            rtsd    #4, r6-r6
