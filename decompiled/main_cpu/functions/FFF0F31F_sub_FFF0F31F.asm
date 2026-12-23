; ============================================================================
; Function: sub_FFF0F31F
; Address:  0xFFF0F31F - 0xFFF0F33C (size=29 bytes, chunks=1)
; ============================================================================

sub_FFF0F31F:
  ; XREF IN: 0xFFF0F30B(Data_Offset)
  FFF0F31F  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0F325  F55640            btst    #6, 40h[r5].b
  FFF0F328  FCDB40            sceq.l  r4
  FFF0F32B  7C04              btst    #0, r4
  FFF0F32D  FCF95240          bmgeu   #6, 40h[r5].b
  FFF0F331  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0F337  F054              bset    #4, [r5].b
  FFF0F339  6601              mov.l   #0, r1
  FFF0F33B  02                rts
