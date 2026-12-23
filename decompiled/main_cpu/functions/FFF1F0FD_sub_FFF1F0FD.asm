; ============================================================================
; Function: sub_FFF1F0FD
; Address:  0xFFF1F0FD - 0xFFF1F114 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1F173 (sub_FFF1F161) [Code_Near_Call]
; ============================================================================

sub_FFF1F0FD:
  ; XREF IN: 0xFFF1F173(Code_Near_Call), 0xFFF0877E(Data_Offset)
  FFF1F0FD  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F103  7C01              btst    #0, r1
  FFF1F105  FCFD5201          bmgeu   #7, 1[r5].b
  FFF1F109  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F10F  F054              bset    #4, [r5].b
  FFF1F111  F056              bset    #6, [r5].b
  FFF1F113  02                rts
