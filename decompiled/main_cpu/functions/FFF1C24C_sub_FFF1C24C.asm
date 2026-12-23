; ============================================================================
; Function: sub_FFF1C24C
; Address:  0xFFF1C24C - 0xFFF1C280 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B95F (sub_FFF1B771) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF244AA (sub_FFF244AA) [Code_Near_Call]
;   -> 0xFFF246FB (sub_FFF246FB) [Code_Near_Call]
; ============================================================================

sub_FFF1C24C:
  ; XREF IN: 0xFFF1B95F(Code_Near_Call)
  FFF1C24C  2E27              bra.b   loc_FFF1C273  ; XREF OUT: 0xFFF1C273:loc_FFF1C273
loc_FFF1C24E:
  ; XREF IN: 0xFFF1C27D(Code_Near_Jump)
  FFF1C24E  5835              movu.b  [r3], r5
  FFF1C250  6135              cmp     #3, r5
  FFF1C252  202D              beq.b   loc_FFF1C27F  ; XREF OUT: 0xFFF1C27F:loc_FFF1C27F
  FFF1C254  FB22B7D50000      mov.l   #byte_D5B7, r2  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1C25A  F82403            mov.b   #3, [r2]
  FFF1C25D  6601              mov.l   #0, r1
  FFF1C25F  054B8200          bsr.a   sub_FFF244AA  ; XREF OUT: 0xFFF244AA:sub_FFF244AA
  FFF1C263  FBF2B9D50000      mov.l   #byte_D5B9, r15  ; XREF OUT: 0x0000D5B9:byte_D5B9
  FFF1C269  58F5              movu.b  [r15], r5
  FFF1C26B  6105              cmp     #0, r5
  FFF1C26D  2112              bne.b   loc_FFF1C27F  ; XREF OUT: 0xFFF1C27F:loc_FFF1C27F
  FFF1C26F  058C8400          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
loc_FFF1C273:
  ; XREF IN: 0xFFF1C24C(Code_Near_Jump)
  FFF1C273  FB32A8B50000      mov.l   #byte_B5A8, r3  ; XREF OUT: 0x0000B5A8:byte_B5A8
  FFF1C279  5835              movu.b  [r3], r5
  FFF1C27B  6105              cmp     #0, r5
  FFF1C27D  21D1              bne.b   loc_FFF1C24E  ; XREF OUT: 0xFFF1C24E:loc_FFF1C24E
loc_FFF1C27F:
  ; XREF IN: 0xFFF1C252(Code_Near_Jump), 0xFFF1C26D(Code_Near_Jump)
  FFF1C27F  02                rts
