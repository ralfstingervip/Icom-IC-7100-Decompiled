; ============================================================================
; Function: sub_FFF36CD9
; Address:  0xFFF36CD9 - 0xFFF36D10 (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36C48 (sub_FFF36C36) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2AF57 (sub_FFF2AF57) [Code_Near_Call]
; ============================================================================

sub_FFF36CD9:
  ; XREF IN: 0xFFF36C48(Code_Near_Call)
  FFF36CD9  7EA6              push.l  r6
  FFF36CDB  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF36CE1  5A45B105          movu.b  5B1h[r4], r5
  FFF36CE5  6606              mov.l   #0, r6
  FFF36CE7  6105              cmp     #0, r5
  FFF36CE9  2010              beq.b   loc_FFF36CF9  ; XREF OUT: 0xFFF36CF9:loc_FFF36CF9
  FFF36CEB  FB5282B90000      mov.l   #byte_B982, r5  ; XREF OUT: 0x0000B982:byte_B982
  FFF36CF1  F657EA01          btst    #7, 1EAh[r5].b
  FFF36CF5  2014              beq.b   loc_FFF36D09  ; XREF OUT: 0xFFF36D09:loc_FFF36D09
  FFF36CF7  2E14              bra.b   loc_FFF36D0B  ; XREF OUT: 0xFFF36D0B:loc_FFF36D0B
loc_FFF36CF9:
  ; XREF IN: 0xFFF36CE9(Code_Near_Jump)
  FFF36CF9  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF36CFF  59514B            movu.b  4Bh[r5], r1
  FFF36D02  055542FF          bsr.a   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF36D06  6101              cmp     #0, r1
  FFF36D08  1B                bne.s   loc_FFF36D0B  ; XREF OUT: 0xFFF36D0B:loc_FFF36D0B
loc_FFF36D09:
  ; XREF IN: 0xFFF36CF5(Code_Near_Jump)
  FFF36D09  6616              mov.l   #1, r6
loc_FFF36D0B:
  ; XREF IN: 0xFFF36CF7(Code_Near_Jump), 0xFFF36D08(Code_Near_Jump)
  FFF36D0B  EF61              mov.l   r6, r1
  FFF36D0D  3F6601            rtsd    #4, r6-r6
