; ============================================================================
; Function: sub_FFF1CB1B
; Address:  0xFFF1CB1B - 0xFFF1CB2F (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1CB3B (sub_FFF1CB2F) [Code_Near_Call]
; ============================================================================

sub_FFF1CB1B:
  ; XREF IN: 0xFFF1CB3B(Code_Near_Call)
  FFF1CB1B  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF1CB21  6611              mov.l   #1, r1
  FFF1CB23  F451              btst    #1, [r5].b
  FFF1CB25  19                bne.s   loc_FFF1CB2E  ; XREF OUT: 0xFFF1CB2E:loc_FFF1CB2E
  FFF1CB26  F455              btst    #5, [r5].b
  FFF1CB28  1E                bne.s   loc_FFF1CB2E  ; XREF OUT: 0xFFF1CB2E:loc_FFF1CB2E
  FFF1CB29  F454              btst    #4, [r5].b
  FFF1CB2B  1B                bne.s   loc_FFF1CB2E  ; XREF OUT: 0xFFF1CB2E:loc_FFF1CB2E
  FFF1CB2C  6601              mov.l   #0, r1
loc_FFF1CB2E:
  ; XREF IN: 0xFFF1CB25(Code_Near_Jump), 0xFFF1CB28(Code_Near_Jump), 0xFFF1CB2B(Code_Near_Jump)
  FFF1CB2E  02                rts
