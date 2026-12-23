; ============================================================================
; Function: sub_FFF3470C
; Address:  0xFFF3470C - 0xFFF3475A (size=78 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF56BE5 (sub_FFF56BE5) [Code_Near_Call]
;   -> 0xFFF56BF2 (sub_FFF56BF2) [Code_Near_Call]
;   -> 0xFFF4CB2B (sub_FFF4CB2B) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF3470C:
  ; XREF IN: 0xFFF7FCFC(Data_Offset)
  FFF3470C  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF34712  5A45B105          movu.b  5B1h[r4], r5
  FFF34716  6105              cmp     #0, r5
  FFF34718  2110              bne.b   loc_FFF34728  ; XREF OUT: 0xFFF34728:loc_FFF34728
  FFF3471A  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF34720  5851              movu.b  [r5], r1
  FFF34722  05C32402          bsr.a   sub_FFF56BE5  ; XREF OUT: 0xFFF56BE5:sub_FFF56BE5
  FFF34726  2E0E              bra.b   loc_FFF34734  ; XREF OUT: 0xFFF34734:loc_FFF34734
loc_FFF34728:
  ; XREF IN: 0xFFF34718(Code_Near_Jump)
  FFF34728  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF3472E  5851              movu.b  [r5], r1
  FFF34730  05C22402          bsr.a   sub_FFF56BF2  ; XREF OUT: 0xFFF56BF2:sub_FFF56BF2
loc_FFF34734:
  ; XREF IN: 0xFFF34726(Code_Near_Jump)
  FFF34734  6101              cmp     #0, r1
  FFF34736  2115              bne.b   loc_FFF3474B  ; XREF OUT: 0xFFF3474B:loc_FFF3474B
  FFF34738  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3473E  F456              btst    #6, [r5].b
  FFF34740  1F                bne.s   loc_FFF34747  ; XREF OUT: 0xFFF34747:loc_FFF34747
  FFF34741  6611              mov.l   #1, r1
  FFF34743  05E88301          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
loc_FFF34747:
  ; XREF IN: 0xFFF34740(Code_Near_Jump)
  FFF34747  05E39001          bsr.a   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
loc_FFF3474B:
  ; XREF IN: 0xFFF34736(Code_Near_Jump)
  FFF3474B  05247800          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF3474F  FB52C5D70000      mov.l   #byte_D7C5, r5  ; XREF OUT: 0x0000D7C5:byte_D7C5
  FFF34755  F05E              bclr    #6, [r5].b
  FFF34757  F05F              bclr    #7, [r5].b
  FFF34759  02                rts
