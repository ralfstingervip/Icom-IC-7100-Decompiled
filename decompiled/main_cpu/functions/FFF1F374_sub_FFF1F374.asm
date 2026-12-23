; ============================================================================
; Function: sub_FFF1F374
; Address:  0xFFF1F374 - 0xFFF1F38B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37DD4 (sub_FFF37DCC) [Code_Near_Call]
; ============================================================================

sub_FFF1F374:
  ; XREF IN: 0xFFF37DD4(Code_Near_Call), 0xFFF08786(Data_Offset)
  FFF1F374  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F37A  7C01              btst    #0, r1
  FFF1F37C  FCF15201          bmgeu   #4, 1[r5].b
  FFF1F380  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F386  F056              bset    #6, [r5].b
  FFF1F388  F054              bset    #4, [r5].b
  FFF1F38A  02                rts
