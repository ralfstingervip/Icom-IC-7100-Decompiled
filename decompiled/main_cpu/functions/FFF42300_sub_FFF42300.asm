; ============================================================================
; Function: sub_FFF42300
; Address:  0xFFF42300 - 0xFFF423A3 (size=163 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF42265 (sub_FFF4224B) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF0E61E (sub_FFF0E61E) [Code_Near_Call]
;   -> 0xFFF42500 (sub_FFF42500) [Code_Near_Call]
; ============================================================================

sub_FFF42300:
  ; XREF IN: 0xFFF42265(Code_Near_Call)
  FFF42300  6E67              pushm   r6-r7
  FFF42302  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF42308  5B17              movu.b  r1, r7
  FFF4230A  6602              mov.l   #0, r2
  FFF4230C  F54232            btst    #2, 32h[r4].b
  FFF4230F  200C              beq.b   loc_FFF4231B  ; XREF OUT: 0xFFF4231B:loc_FFF4231B
  FFF42311  594332            movu.b  32h[r4], r3
  FFF42314  6433              and     #3, r3
  FFF42316  4773              cmp     r7, r3
  FFF42318  1B                bne.s   loc_FFF4231B  ; XREF OUT: 0xFFF4231B:loc_FFF4231B
  FFF42319  6612              mov.l   #1, r2
loc_FFF4231B:
  ; XREF IN: 0xFFF4230F(Code_Near_Jump), 0xFFF42318(Code_Near_Jump)
  FFF4231B  6102              cmp     #0, r2
  FFF4231D  3B8300            bne.w   loc_FFF423A0  ; XREF OUT: 0xFFF423A0:loc_FFF423A0
  FFF42320  F14331            bset    #3, 31h[r4].b
  FFF42323  05C2D0FC          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF42327  397C00            bsr.w   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF4232A  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF42330  594532            movu.b  32h[r4], r5
  FFF42333  EF73              mov.l   r7, r3
  FFF42335  7625FC00          and     #0FCh, r5
  FFF42339  6433              and     #3, r3
  FFF4233B  5735              or      r3, r5
  FFF4233D  C74532            mov.b   r5, 32h[r4]
  FFF42340  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF42346  F457              btst    #7, [r5].b
  FFF42348  2158              bne.b   loc_FFF423A0  ; XREF OUT: 0xFFF423A0:loc_FFF423A0
  FFF4234A  FB32BFD30000      mov.l   #byte_D3BF, r3  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF42350  B135              movu.b  4[r3], r5
  FFF42352  64F5              and     #0Fh, r5
  FFF42354  6175              cmp     #7, r5
  FFF42356  214A              bne.b   loc_FFF423A0  ; XREF OUT: 0xFFF423A0:loc_FFF423A0
  FFF42358  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF4235E  6616              mov.l   #1, r6
  FFF42360  F457              btst    #7, [r5].b
  FFF42362  2122              bne.b   loc_FFF42384  ; XREF OUT: 0xFFF42384:loc_FFF42384
  FFF42364  FB4292DA0000      mov.l   #byte_DA92, r4  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF4236A  F447              btst    #7, [r4].b
  FFF4236C  2118              bne.b   loc_FFF42384  ; XREF OUT: 0xFFF42384:loc_FFF42384
  FFF4236E  FB4212890000      mov.l   #byte_8912, r4  ; XREF OUT: 0x00008912:byte_8912
  FFF42374  F447              btst    #7, [r4].b
  FFF42376  210E              bne.b   loc_FFF42384  ; XREF OUT: 0xFFF42384:loc_FFF42384
  FFF42378  F456              btst    #6, [r5].b
  FFF4237A  1A                bne.s   loc_FFF42384  ; XREF OUT: 0xFFF42384:loc_FFF42384
  FFF4237B  054AC1FF          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF4237F  6101              cmp     #0, r1
  FFF42381  1B                bne.s   loc_FFF42384  ; XREF OUT: 0xFFF42384:loc_FFF42384
  FFF42382  6606              mov.l   #0, r6
loc_FFF42384:
  ; XREF IN: 0xFFF42362(Code_Near_Jump), 0xFFF4236C(Code_Near_Jump), 0xFFF42376(Code_Near_Jump), 0xFFF4237A(Code_Near_Jump), 0xFFF42381(Code_Near_Jump)
  FFF42384  6106              cmp     #0, r6
  FFF42386  211A              bne.b   loc_FFF423A0  ; XREF OUT: 0xFFF423A0:loc_FFF423A0
  FFF42388  FB12BFD30000      mov.l   #byte_D3BF, r1  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF4238E  EF72              mov.l   r7, r2
  FFF42390  058EC2FC          bsr.a   sub_FFF0E61E  ; XREF OUT: 0xFFF0E61E:sub_FFF0E61E
  FFF42394  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4239A  C41433            mov.b   [r1], 33h[r4]
  FFF4239D  396301            bsr.w   sub_FFF42500  ; XREF OUT: 0xFFF42500:sub_FFF42500
loc_FFF423A0:
  ; XREF IN: 0xFFF4231D(Code_Near_Jump), 0xFFF42348(Code_Near_Jump), 0xFFF42356(Code_Near_Jump), 0xFFF42386(Code_Near_Jump)
  FFF423A0  3F6702            rtsd    #8, r6-r7
