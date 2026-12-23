; ============================================================================
; Function: sub_FFF201D5
; Address:  0xFFF201D5 - 0xFFF20231 (size=92 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF39EE5 (sub_FFF39EE5) [Code_Near_Call]
;   -> 0xFFF4CBF0 (sub_FFF4CBF0) [Code_Near_Call]
; ============================================================================

sub_FFF201D5:
  ; XREF IN: 0xFFF7F864(Data_Offset)
  FFF201D5  6611              mov.l   #1, r1
  FFF201D7  0B                bra.s   loc_FFF201DA  ; XREF OUT: 0xFFF201DA:loc_FFF201DA
loc_FFF201D8:
  ; XREF IN: 0xFFF7F86C(Data_Offset)
  FFF201D8  6601              mov.l   #0, r1
loc_FFF201DA:
  ; XREF IN: 0xFFF201D7(Code_Near_Jump)
  FFF201DA  7EA6              push.l  r6
  FFF201DC  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF201E2  EF16              mov.l   r1, r6
  FFF201E4  F457              btst    #7, [r5].b
  FFF201E6  2146              bne.b   loc_FFF2022C  ; XREF OUT: 0xFFF2022C:loc_FFF2022C
  FFF201E8  F456              btst    #6, [r5].b
  FFF201EA  2142              bne.b   loc_FFF2022C  ; XREF OUT: 0xFFF2022C:loc_FFF2022C
  FFF201EC  053FA603          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF201F0  6101              cmp     #0, r1
  FFF201F2  213A              bne.b   loc_FFF2022C  ; XREF OUT: 0xFFF2022C:loc_FFF2022C
  FFF201F4  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF201FA  F55732            btst    #7, 32h[r5].b
  FFF201FD  2029              beq.b   loc_FFF20226  ; XREF OUT: 0xFFF20226:loc_FFF20226
  FFF201FF  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF20205  5A453E01          movu.b  13Eh[r4], r5
  FFF20209  6105              cmp     #0, r5
  FFF2020B  2016              beq.b   loc_FFF20221  ; XREF OUT: 0xFFF20221:loc_FFF20221
  FFF2020D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20213  C74637            mov.b   r6, 37h[r4]
  FFF20216  FB42C0D50000      mov.l   #byte_D5C0, r4  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF2021C  F84401            mov.b   #1, [r4]
  FFF2021F  2E0D              bra.b   loc_FFF2022C  ; XREF OUT: 0xFFF2022C:loc_FFF2022C
loc_FFF20221:
  ; XREF IN: 0xFFF2020B(Code_Near_Jump)
  FFF20221  05C49C01          bsr.a   sub_FFF39EE5  ; XREF OUT: 0xFFF39EE5:sub_FFF39EE5
  FFF20225  0F                bra.s   loc_FFF2022C  ; XREF OUT: 0xFFF2022C:loc_FFF2022C
loc_FFF20226:
  ; XREF IN: 0xFFF201FD(Code_Near_Jump)
  FFF20226  5B61              movu.b  r6, r1
  FFF20228  05C8C902          bsr.a   sub_FFF4CBF0  ; XREF OUT: 0xFFF4CBF0:sub_FFF4CBF0
loc_FFF2022C:
  ; XREF IN: 0xFFF201E6(Code_Near_Jump), 0xFFF201EA(Code_Near_Jump), 0xFFF201F2(Code_Near_Jump), 0xFFF2021F(Code_Near_Jump), 0xFFF20225(Code_Near_Jump)
  FFF2022C  6601              mov.l   #0, r1
  FFF2022E  3F6601            rtsd    #4, r6-r6
