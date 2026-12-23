; ============================================================================
; Function: sub_FFF1EDE8
; Address:  0xFFF1EDE8 - 0xFFF1EDFE (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1EE55 (sub_FFF1EE4A) [Code_Near_Call]
; ============================================================================

sub_FFF1EDE8:
  ; XREF IN: 0xFFF1EE55(Code_Near_Call), 0xFFF0871A(Data_Offset)
  FFF1EDE8  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1EDEE  7C01              btst    #0, r1
  FFF1EDF0  FCE452            bmgeu   #1, [r5].b
  FFF1EDF3  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1EDF9  F056              bset    #6, [r5].b
  FFF1EDFB  F054              bset    #4, [r5].b
  FFF1EDFD  02                rts
