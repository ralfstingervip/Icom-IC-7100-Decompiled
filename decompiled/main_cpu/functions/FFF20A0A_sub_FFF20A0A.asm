; ============================================================================
; Function: sub_FFF20A0A
; Address:  0xFFF20A0A - 0xFFF20A88 (size=126 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF56CD2 (sub_FFF56CD2) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Call]
;   -> 0xFFF3EF52 (sub_FFF3EF52) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
; ============================================================================

sub_FFF20A0A:
  ; XREF IN: 0xFFF7F6CC(Data_Offset)
  FFF20A0A  7EA6              push.l  r6
  FFF20A0C  05046301          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF20A10  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF20A16  6626              mov.l   #2, r6
  FFF20A18  F457              btst    #7, [r5].b
  FFF20A1A  2169              bne.b   loc_FFF20A83  ; XREF OUT: 0xFFF20A83:loc_FFF20A83
  FFF20A1C  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF20A22  5845              movu.b  [r4], r5
  FFF20A24  6105              cmp     #0, r5
  FFF20A26  205D              beq.b   loc_FFF20A83  ; XREF OUT: 0xFFF20A83:loc_FFF20A83
  FFF20A28  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20A2E  F55732            btst    #7, 32h[r5].b
  FFF20A31  214A              bne.b   loc_FFF20A7B  ; XREF OUT: 0xFFF20A7B:loc_FFF20A7B
  FFF20A33  595434            movu.b  34h[r5], r4
  FFF20A36  FD78C4C000        tst     #0C0h, r4
  FFF20A3B  2140              bne.b   loc_FFF20A7B  ; XREF OUT: 0xFFF20A7B:loc_FFF20A7B
  FFF20A3D  FB4233BF0000      mov.l   #byte_BF33, r4  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF20A43  5845              movu.b  [r4], r5
  FFF20A45  6105              cmp     #0, r5
  FFF20A47  2018              beq.b   loc_FFF20A5F  ; XREF OUT: 0xFFF20A5F:loc_FFF20A5F
  FFF20A49  05E29D03          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF20A4D  6101              cmp     #0, r1
  FFF20A4F  16                beq.s   loc_FFF20A55  ; XREF OUT: 0xFFF20A55:loc_FFF20A55
  FFF20A50  05826203          bsr.a   sub_FFF56CD2  ; XREF OUT: 0xFFF56CD2:sub_FFF56CD2
  FFF20A54  0F                bra.s   loc_FFF20A5B  ; XREF OUT: 0xFFF20A5B:loc_FFF20A5B
loc_FFF20A55:
  ; XREF IN: 0xFFF20A4F(Code_Near_Jump)
  FFF20A55  6601              mov.l   #0, r1
  FFF20A57  05A4E501          bsr.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
loc_FFF20A5B:
  ; XREF IN: 0xFFF20A54(Code_Near_Jump)
  FFF20A5B  6646              mov.l   #4, r6
  FFF20A5D  2E26              bra.b   loc_FFF20A83  ; XREF OUT: 0xFFF20A83:loc_FFF20A83
loc_FFF20A5F:
  ; XREF IN: 0xFFF20A47(Code_Near_Jump)
  FFF20A5F  05F3E401          bsr.a   sub_FFF3EF52  ; XREF OUT: 0xFFF3EF52:sub_FFF3EF52
  FFF20A63  6101              cmp     #0, r1
  FFF20A65  211E              bne.b   loc_FFF20A83  ; XREF OUT: 0xFFF20A83:loc_FFF20A83
  FFF20A67  FB4233BF0000      mov.l   #byte_BF33, r4  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF20A6D  5845              movu.b  [r4], r5
  FFF20A6F  6616              mov.l   #1, r6
  FFF20A71  6105              cmp     #0, r5
  FFF20A73  FCDB10            sceq.l  r1
  FFF20A76  0585E501          bsr.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
  FFF20A7A  09                bra.s   loc_FFF20A83  ; XREF OUT: 0xFFF20A83:loc_FFF20A83
loc_FFF20A7B:
  ; XREF IN: 0xFFF20A31(Code_Near_Jump), 0xFFF20A3B(Code_Near_Jump)
  FFF20A7B  05109701          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF20A7F  05295E01          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
loc_FFF20A83:
  ; XREF IN: 0xFFF20A1A(Code_Near_Jump), 0xFFF20A26(Code_Near_Jump), 0xFFF20A5D(Code_Near_Jump), 0xFFF20A65(Code_Near_Jump), 0xFFF20A7A(Code_Near_Jump)
  FFF20A83  EF61              mov.l   r6, r1
  FFF20A85  3F6601            rtsd    #4, r6-r6
