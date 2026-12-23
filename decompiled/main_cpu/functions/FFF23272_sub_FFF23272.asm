; ============================================================================
; Function: sub_FFF23272
; Address:  0xFFF23272 - 0xFFF232E0 (size=110 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23272:
  ; XREF IN: 0xFFF7F45C(Data_Offset)
  FFF23272  05380302          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF23276  6101              cmp     #0, r1
  FFF23278  2010              beq.b   loc_FFF23288  ; XREF OUT: 0xFFF23288:loc_FFF23288
  FFF2327A  FB22F332F2FF      mov.l   #sub_FFF232F3, r2  ; XREF OUT: 0xFFF232F3:sub_FFF232F3
  FFF23280  FB12FD32F2FF      mov.l   #sub_FFF232FD, r1  ; XREF OUT: 0xFFF232FD:sub_FFF232FD
  FFF23286  2E40              bra.b   loc_FFF232C6  ; XREF OUT: 0xFFF232C6:loc_FFF232C6
loc_FFF23288:
  ; XREF IN: 0xFFF23278(Code_Near_Jump)
  FFF23288  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2328E  5A45B105          movu.b  5B1h[r4], r5
  FFF23292  6105              cmp     #0, r5
  FFF23294  2039              beq.b   loc_FFF232CD  ; XREF OUT: 0xFFF232CD:loc_FFF232CD
  FFF23296  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2329C  FB22F332F2FF      mov.l   #sub_FFF232F3, r2  ; XREF OUT: 0xFFF232F3:sub_FFF232F3
  FFF232A2  F457              btst    #7, [r5].b
  FFF232A4  211C              bne.b   loc_FFF232C0  ; XREF OUT: 0xFFF232C0:loc_FFF232C0
  FFF232A6  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF232AC  F457              btst    #7, [r5].b
  FFF232AE  2112              bne.b   loc_FFF232C0  ; XREF OUT: 0xFFF232C0:loc_FFF232C0
  FFF232B0  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF232B6  F457              btst    #7, [r5].b
  FFF232B8  18                bne.s   loc_FFF232C0  ; XREF OUT: 0xFFF232C0:loc_FFF232C0
  FFF232B9  FB12E932F2FF      mov.l   #sub_FFF232E9, r1  ; XREF OUT: 0xFFF232E9:sub_FFF232E9
  FFF232BF  0F                bra.s   loc_FFF232C6  ; XREF OUT: 0xFFF232C6:loc_FFF232C6
loc_FFF232C0:
  ; XREF IN: 0xFFF232A4(Code_Near_Jump), 0xFFF232AE(Code_Near_Jump), 0xFFF232B8(Code_Near_Jump)
  FFF232C0  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
loc_FFF232C6:
  ; XREF IN: 0xFFF23286(Code_Near_Jump), 0xFFF232BF(Code_Near_Jump)
  FFF232C6  6604              mov.l   #0, r4
  FFF232C8  7543C8            mov.l   #-38h, r3
  FFF232CB  2E0F              bra.b   loc_FFF232DA  ; XREF OUT: 0xFFF232DA:loc_FFF232DA
loc_FFF232CD:
  ; XREF IN: 0xFFF23294(Code_Near_Jump)
  FFF232CD  FB22E032F2FF      mov.l   #sub_FFF232E0, r2  ; XREF OUT: 0xFFF232E0:sub_FFF232E0
  FFF232D3  EF21              mov.l   r2, r1
  FFF232D5  6604              mov.l   #0, r4
  FFF232D7  754325            mov.l   #25h, r3 ; '%'
loc_FFF232DA:
  ; XREF IN: 0xFFF232CB(Code_Near_Jump)
  FFF232DA  3976B9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF232DD  6611              mov.l   #1, r1
  FFF232DF  02                rts
