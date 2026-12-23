; ============================================================================
; Function: sub_FFF2358D
; Address:  0xFFF2358D - 0xFFF235A6 (size=25 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF2358D:
  ; XREF IN: 0xFFF23576(Data_Offset)
  FFF2358D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF23593  F054              bset    #4, [r5].b
  FFF23595  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2359B  F9443F08          mov.b   #8, 3Fh[r4]
  FFF2359F  0546BEFE          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF235A3  6631              mov.l   #3, r1
  FFF235A5  02                rts
