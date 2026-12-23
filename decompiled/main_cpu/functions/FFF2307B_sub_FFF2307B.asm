; ============================================================================
; Function: sub_FFF2307B
; Address:  0xFFF2307B - 0xFFF23090 (size=21 bytes, chunks=1)
; ============================================================================

sub_FFF2307B:
  ; XREF IN: 0xFFF23068(Data_Offset)
  FFF2307B  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF23081  FCFD5F2F          bnot    #7, 2Fh[r5].b
  FFF23085  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2308B  F054              bset    #4, [r5].b
  FFF2308D  6601              mov.l   #0, r1
  FFF2308F  02                rts
