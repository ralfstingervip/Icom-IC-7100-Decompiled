; ============================================================================
; Function: sub_FFF1C2DF
; Address:  0xFFF1C2DF - 0xFFF1C302 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B8CA (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF1C2DF:
  ; XREF IN: 0xFFF1B8CA(Code_Near_Call)
  FFF1C2DF  FB4213D60000      mov.l   #byte_D613, r4  ; XREF OUT: 0x0000D613:byte_D613
  FFF1C2E5  5845              movu.b  [r4], r5
  FFF1C2E7  6601              mov.l   #0, r1
  FFF1C2E9  6115              cmp     #1, r5
  FFF1C2EB  2116              bne.b   loc_FFF1C301  ; XREF OUT: 0xFFF1C301:loc_FFF1C301
  FFF1C2ED  FB42B6B50000      mov.l   #byte_B5B6, r4  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF1C2F3  F445              btst    #5, [r4].b
  FFF1C2F5  200C              beq.b   loc_FFF1C301  ; XREF OUT: 0xFFF1C301:loc_FFF1C301
  FFF1C2F7  F447              btst    #7, [r4].b
  FFF1C2F9  10                beq.s   loc_FFF1C301  ; XREF OUT: 0xFFF1C301:loc_FFF1C301
  FFF1C2FA  6224              add     #2, r4
  FFF1C2FC  F443              btst    #3, [r4].b
  FFF1C2FE  13                beq.s   loc_FFF1C301  ; XREF OUT: 0xFFF1C301:loc_FFF1C301
  FFF1C2FF  6611              mov.l   #1, r1
loc_FFF1C301:
  ; XREF IN: 0xFFF1C2EB(Code_Near_Jump), 0xFFF1C2F5(Code_Near_Jump), 0xFFF1C2F9(Code_Near_Jump), 0xFFF1C2FE(Code_Near_Jump)
  FFF1C301  02                rts
