; ============================================================================
; Function: sub_FFF445AF
; Address:  0xFFF445AF - 0xFFF445C9 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44643 (sub_FFF44643) [Code_Near_Call]
; ============================================================================

sub_FFF445AF:
  ; XREF IN: 0xFFF44643(Code_Near_Call)
  FFF445AF  FB527FDB0000      mov.l   #byte_DB7F, r5  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF445B5  6601              mov.l   #0, r1
  FFF445B7  F457              btst    #7, [r5].b
  FFF445B9  200F              beq.b   loc_FFF445C8  ; XREF OUT: 0xFFF445C8:loc_FFF445C8
  FFF445BB  FB52CC3F0000      mov.l   #byte_3FCC, r5  ; XREF OUT: 0x00003FCC:byte_3FCC
  FFF445C1  5C55              movu.w  [r5], r5
  FFF445C3  6105              cmp     #0, r5
  FFF445C5  1B                bne.s   loc_FFF445C8  ; XREF OUT: 0xFFF445C8:loc_FFF445C8
  FFF445C6  6611              mov.l   #1, r1
loc_FFF445C8:
  ; XREF IN: 0xFFF445B9(Code_Near_Jump), 0xFFF445C5(Code_Near_Jump)
  FFF445C8  02                rts
