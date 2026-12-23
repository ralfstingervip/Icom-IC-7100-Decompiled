; ============================================================================
; Function: sub_FFF25AA8
; Address:  0xFFF25AA8 - 0xFFF25B4E (size=166 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26656 (sub_FFF2652E) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF3F694 (sub_FFF3F694) [Code_Near_Call]
;   -> 0xFFF0E548 (sub_FFF0E548) [Code_Near_Call]
;   -> 0xFFF0E5BE (sub_FFF0E5BE) [Code_Near_Call]
; ============================================================================

sub_FFF25AA8:
  ; XREF IN: 0xFFF26656(Code_Near_Call)
  FFF25AA8  6E69              pushm   r6-r9
  FFF25AAA  EF27              mov.l   r2, r7
  FFF25AAC  EF19              mov.l   r1, r9
  FFF25AAE  05029C01          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF25AB2  5B77              movu.b  r7, r7
  FFF25AB4  EF18              mov.l   r1, r8
  FFF25AB6  6616              mov.l   #1, r6
  FFF25AB8  6107              cmp     #0, r7
  FFF25ABA  2160              bne.b   loc_FFF25B1A  ; XREF OUT: 0xFFF25B1A:loc_FFF25B1A
  FFF25ABC  FB52AAD50000      mov.l   #byte_D5AA, r5  ; XREF OUT: 0x0000D5AA:byte_D5AA
  FFF25AC2  F455              btst    #5, [r5].b
  FFF25AC4  2012              beq.b   loc_FFF25AD6  ; XREF OUT: 0xFFF25AD6:loc_FFF25AD6
  FFF25AC6  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF25ACC  6606              mov.l   #0, r6
  FFF25ACE  F457              btst    #7, [r5].b
  FFF25AD0  204C              beq.b   loc_FFF25B1C  ; XREF OUT: 0xFFF25B1C:loc_FFF25B1C
  FFF25AD2  6646              mov.l   #4, r6
  FFF25AD4  2E48              bra.b   loc_FFF25B1C  ; XREF OUT: 0xFFF25B1C:loc_FFF25B1C
loc_FFF25AD6:
  ; XREF IN: 0xFFF25AC4(Code_Near_Jump)
  FFF25AD6  FB4285DA0000      mov.l   #byte_DA85, r4  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF25ADC  F444              btst    #4, [r4].b
  FFF25ADE  10                beq.s   loc_FFF25AE6  ; XREF OUT: 0xFFF25AE6:loc_FFF25AE6
  FFF25ADF  F457              btst    #7, [r5].b
  FFF25AE1  15                beq.s   loc_FFF25AE6  ; XREF OUT: 0xFFF25AE6:loc_FFF25AE6
  FFF25AE2  6636              mov.l   #3, r6
  FFF25AE4  2E38              bra.b   loc_FFF25B1C  ; XREF OUT: 0xFFF25B1C:loc_FFF25B1C
loc_FFF25AE6:
  ; XREF IN: 0xFFF25ADE(Code_Near_Jump), 0xFFF25AE1(Code_Near_Jump)
  FFF25AE6  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF25AEC  B13D              movu.b  5[r3], r5
  FFF25AEE  6105              cmp     #0, r5
  FFF25AF0  202C              beq.b   loc_FFF25B1C  ; XREF OUT: 0xFFF25B1C:loc_FFF25B1C
  FFF25AF2  05A29B01          bsr.a   sub_FFF3F694  ; XREF OUT: 0xFFF3F694:sub_FFF3F694
  FFF25AF6  6101              cmp     #0, r1
  FFF25AF8  2124              bne.b   loc_FFF25B1C  ; XREF OUT: 0xFFF25B1C:loc_FFF25B1C
  FFF25AFA  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF25B00  B13D              movu.b  5[r3], r5
  FFF25B02  EF81              mov.l   r8, r1
  FFF25B04  6125              cmp     #2, r5
  FFF25B06  FCDB28            scge.l  r2
  FFF25B09  053F8AFE          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF25B0D  7C71              btst    #7, r1
  FFF25B0F  200D              beq.b   loc_FFF25B1C  ; XREF OUT: 0xFFF25B1C:loc_FFF25B1C
  FFF25B11  EF81              mov.l   r8, r1
  FFF25B13  05AB8AFE          bsr.a   sub_FFF0E5BE  ; XREF OUT: 0xFFF0E5BE:sub_FFF0E5BE
  FFF25B17  6101              cmp     #0, r1
  FFF25B19  13                beq.s   loc_FFF25B1C  ; XREF OUT: 0xFFF25B1C:loc_FFF25B1C
loc_FFF25B1A:
  ; XREF IN: 0xFFF25ABA(Code_Near_Jump)
  FFF25B1A  6626              mov.l   #2, r6
loc_FFF25B1C:
  ; XREF IN: 0xFFF25AD0(Code_Near_Jump), 0xFFF25AD4(Code_Near_Jump), 0xFFF25AE4(Code_Near_Jump), 0xFFF25AF0(Code_Near_Jump), 0xFFF25AF8(Code_Near_Jump), 0xFFF25B0F(Code_Near_Jump), 0xFFF25B19(Code_Near_Jump)
  FFF25B1C  5B99              movu.b  r9, r9
  FFF25B1E  6109              cmp     #0, r9
  FFF25B20  200C              beq.b   loc_FFF25B2C  ; XREF OUT: 0xFFF25B2C:loc_FFF25B2C
  FFF25B22  FB42E0B6F9FF      mov.l   #unk_FFF9B6E0, r4  ; XREF OUT: 0xFFF9B6E0:unk_FFF9B6E0
  FFF25B28  FEC645            movu.b  [r6, r4], r5
  FFF25B2B  0A                bra.s   loc_FFF25B35  ; XREF OUT: 0xFFF25B35:loc_FFF25B35
loc_FFF25B2C:
  ; XREF IN: 0xFFF25B20(Code_Near_Jump)
  FFF25B2C  FB42DBB6F9FF      mov.l   #unk_FFF9B6DB, r4  ; XREF OUT: 0xFFF9B6DB:unk_FFF9B6DB
  FFF25B32  FEC645            movu.b  [r6, r4], r5
loc_FFF25B35:
  ; XREF IN: 0xFFF25B2B(Code_Near_Jump)
  FFF25B35  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25B3B  593427            movu.b  27h[r3], r4
  FFF25B3E  6475              and     #7, r5
  FFF25B40  76248F00          and     #8Fh, r4
  FFF25B44  6C45              shll    #4, r5
  FFF25B46  5754              or      r5, r4
  FFF25B48  C73427            mov.b   r4, 27h[r3]
  FFF25B4B  3F6904            rtsd    #10h, r6-r9
