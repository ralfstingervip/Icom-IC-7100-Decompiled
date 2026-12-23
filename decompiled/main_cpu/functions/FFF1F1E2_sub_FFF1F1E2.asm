; ============================================================================
; Function: sub_FFF1F1E2
; Address:  0xFFF1F1E2 - 0xFFF1F1F9 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1F268 (sub_FFF1F256) [Code_Near_Call]
; ============================================================================

sub_FFF1F1E2:
  ; XREF IN: 0xFFF1F268(Code_Near_Call), 0xFFF0872C(Data_Offset)
  FFF1F1E2  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F1E8  7C01              btst    #0, r1
  FFF1F1EA  FCF95201          bmgeu   #6, 1[r5].b
  FFF1F1EE  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F1F4  F056              bset    #6, [r5].b
  FFF1F1F6  F054              bset    #4, [r5].b
  FFF1F1F8  02                rts
