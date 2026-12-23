; ============================================================================
; Function: sub_FFF2237E
; Address:  0xFFF2237E - 0xFFF223EC (size=110 bytes, chunks=1)
; Callees (12):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF35BB5 (sub_FFF35BB5) [Code_Near_Call]
;   -> 0xFFF3EEE5 (sub_FFF3EEE5) [Code_Near_Call]
;   -> 0xFFF3C51B (sub_FFF3C51B) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
; ============================================================================

sub_FFF2237E:
  ; XREF IN: 0xFFF22351(Data_Offset)
  FFF2237E  6611              mov.l   #1, r1
  FFF22380  7EA6              push.l  r6
  FFF22382  EF16              mov.l   r1, r6
  FFF22384  05B0C501          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF22388  058AC601          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF2238C  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF22392  B145              movu.b  4[r4], r5
  FFF22394  64F5              and     #0Fh, r5
  FFF22396  6185              cmp     #8, r5
  FFF22398  210C              bne.b   loc_FFF223A4  ; XREF OUT: 0xFFF223A4:loc_FFF223A4
  FFF2239A  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF223A0  F457              btst    #7, [r5].b
  FFF223A2  2145              bne.b   loc_FFF223E7  ; XREF OUT: 0xFFF223E7:loc_FFF223E7
loc_FFF223A4:
  ; XREF IN: 0xFFF22398(Code_Near_Jump)
  FFF223A4  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF223AA  5A45B105          movu.b  5B1h[r4], r5
  FFF223AE  6105              cmp     #0, r5
  FFF223B0  2137              bne.b   loc_FFF223E7  ; XREF OUT: 0xFFF223E7:loc_FFF223E7
  FFF223B2  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF223B8  F5574A            btst    #7, 4Ah[r5].b
  FFF223BB  212C              bne.b   loc_FFF223E7  ; XREF OUT: 0xFFF223E7:loc_FFF223E7
  FFF223BD  5B61              movu.b  r6, r1
  FFF223BF  05F63701          bsr.a   sub_FFF35BB5  ; XREF OUT: 0xFFF35BB5:sub_FFF35BB5
  FFF223C3  0522CB01          bsr.a   sub_FFF3EEE5  ; XREF OUT: 0xFFF3EEE5:sub_FFF3EEE5
  FFF223C7  0554A101          bsr.a   sub_FFF3C51B  ; XREF OUT: 0xFFF3C51B:sub_FFF3C51B
  FFF223CB  05A03E04          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF223CF  05A4CD04          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF223D3  05236504          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF223D7  05D21CFF          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF223DB  058BA101          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF223DF  05A3A101          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF223E3  05C5A101          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
loc_FFF223E7:
  ; XREF IN: 0xFFF223A2(Code_Near_Jump), 0xFFF223B0(Code_Near_Jump), 0xFFF223BB(Code_Near_Jump)
  FFF223E7  6601              mov.l   #0, r1
  FFF223E9  3F6601            rtsd    #4, r6-r6
