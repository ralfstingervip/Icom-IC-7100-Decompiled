; ============================================================================
; Function: sub_FFF2AC55
; Address:  0xFFF2AC55 - 0xFFF2ACBA (size=101 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF07BF7 (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07D3A (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07DE4 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07ECB (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF21F16 (sub_FFF21EFA) [Code_Near_Call]
;   <- 0xFFF36874 (sub_FFF36857) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF3EAB4 (sub_FFF3EAB4) [Code_Near_Call]
;   -> 0xFFF3EB0E (sub_FFF3EB0E) [Code_Near_Call]
;   -> 0xFFF2ADFE (sub_FFF2ADFE) [Code_Near_Call]
;   -> 0xFFF3EF15 (sub_FFF3EF15) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Jump]
; ============================================================================

sub_FFF2AC55:
  ; XREF IN: 0xFFF07BF7(Code_Near_Call), 0xFFF07D3A(Code_Near_Call), 0xFFF07DE4(Code_Near_Call), 0xFFF07ECB(Code_Near_Call), 0xFFF21F16(Code_Near_Call), 0xFFF36874(Code_Near_Call)
  FFF2AC55  7EA6              push.l  r6
  FFF2AC57  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AC5D  F14F4A            bclr    #7, 4Ah[r4].b
  FFF2AC60  7C01              btst    #0, r1
  FFF2AC62  FCF9424A          bmgeu   #6, 4Ah[r4].b
  FFF2AC66  5B11              movu.b  r1, r1
  FFF2AC68  EF26              mov.l   r2, r6
  FFF2AC6A  6101              cmp     #0, r1
  FFF2AC6C  2120              bne.b   loc_FFF2AC8C  ; XREF OUT: 0xFFF2AC8C:loc_FFF2AC8C
  FFF2AC6E  05463E01          bsr.a   sub_FFF3EAB4  ; XREF OUT: 0xFFF3EAB4:sub_FFF3EAB4
  FFF2AC72  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AC78  F5554A            btst    #5, 4Ah[r5].b
  FFF2AC7B  FCDB52            scgeu.l r5
  FFF2AC7E  EF54              mov.l   r5, r4
  FFF2AC80  5B65              movu.b  r6, r5
  FFF2AC82  4754              cmp     r5, r4
  FFF2AC84  2014              beq.b   loc_FFF2AC98  ; XREF OUT: 0xFFF2AC98:loc_FFF2AC98
  FFF2AC86  05883E01          bsr.a   sub_FFF3EB0E  ; XREF OUT: 0xFFF3EB0E:sub_FFF3EB0E
  FFF2AC8A  2E0E              bra.b   loc_FFF2AC98  ; XREF OUT: 0xFFF2AC98:loc_FFF2AC98
loc_FFF2AC8C:
  ; XREF IN: 0xFFF2AC6C(Code_Near_Jump)
  FFF2AC8C  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AC92  59514B            movu.b  4Bh[r5], r1
  FFF2AC95  396901            bsr.w   sub_FFF2ADFE  ; XREF OUT: 0xFFF2ADFE:sub_FFF2ADFE
loc_FFF2AC98:
  ; XREF IN: 0xFFF2AC84(Code_Near_Jump), 0xFFF2AC8A(Code_Near_Jump)
  FFF2AC98  057D4201          bsr.a   sub_FFF3EF15  ; XREF OUT: 0xFFF3EF15:sub_FFF3EF15
  FFF2AC9C  05CFB503          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF2ACA0  05D34404          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF2ACA4  0552DC03          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF2ACA8  050194FE          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF2ACAC  05BA1801          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF2ACB0  05D21801          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF2ACB4  7EB6              pop     r6
  FFF2ACB6  04F21801          bra.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
