; ============================================================================
; Function: sub_FFF2ACBA
; Address:  0xFFF2ACBA - 0xFFF2ACDD (size=35 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF36833 (sub_FFF367FC) [Code_Near_Call]
;   <- 0xFFF36D74 (sub_FFF36D5D) [Code_Near_Call]
;   <- 0xFFF36DB8 (sub_FFF36D8F) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF3EAB4 (sub_FFF3EAB4) [Code_Near_Call]
;   -> 0xFFF2ADFE (sub_FFF2ADFE) [Code_Near_Call]
;   -> 0xFFF3EF15 (sub_FFF3EF15) [Code_Near_Jump]
; ============================================================================

sub_FFF2ACBA:
  ; XREF IN: 0xFFF36833(Code_Near_Call), 0xFFF36D74(Code_Near_Call), 0xFFF36DB8(Code_Near_Jump)
  FFF2ACBA  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2ACC0  F15F4A            bclr    #7, 4Ah[r5].b
  FFF2ACC3  7C01              btst    #0, r1
  FFF2ACC5  FCF9524A          bmgeu   #6, 4Ah[r5].b
  FFF2ACC9  5B11              movu.b  r1, r1
  FFF2ACCB  6101              cmp     #0, r1
  FFF2ACCD  1E                bne.s   loc_FFF2ACD3  ; XREF OUT: 0xFFF2ACD3:loc_FFF2ACD3
  FFF2ACCE  05E63D01          bsr.a   sub_FFF3EAB4  ; XREF OUT: 0xFFF3EAB4:sub_FFF3EAB4
  FFF2ACD2  0F                bra.s   loc_FFF2ACD9  ; XREF OUT: 0xFFF2ACD9:loc_FFF2ACD9
loc_FFF2ACD3:
  ; XREF IN: 0xFFF2ACCD(Code_Near_Jump)
  FFF2ACD3  59514B            movu.b  4Bh[r5], r1
  FFF2ACD6  392801            bsr.w   sub_FFF2ADFE  ; XREF OUT: 0xFFF2ADFE:sub_FFF2ADFE
loc_FFF2ACD9:
  ; XREF IN: 0xFFF2ACD2(Code_Near_Jump)
  FFF2ACD9  043C4201          bra.a   sub_FFF3EF15  ; XREF OUT: 0xFFF3EF15:sub_FFF3EF15
