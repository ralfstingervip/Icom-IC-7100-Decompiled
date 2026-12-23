; ============================================================================
; Function: sub_FFF434A4
; Address:  0xFFF434A4 - 0xFFF434B6 (size=18 bytes, chunks=1)
; ============================================================================

sub_FFF434A4:
  ; XREF IN: 0xFFF0851F(Data_Offset)
  FFF434A4  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF434AA  C751CF            mov.b   r1, 0CFh[r5]
  FFF434AD  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF434B3  F056              bset    #6, [r5].b
  FFF434B5  02                rts
