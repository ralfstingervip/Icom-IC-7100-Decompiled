; ============================================================================
; Function: sub_FFF4281B
; Address:  0xFFF4281B - 0xFFF42830 (size=21 bytes, chunks=1)
; ============================================================================

sub_FFF4281B:
  ; XREF IN: 0xFFF87610(Data_Offset)
  FFF4281B  FB322BDA0000      mov.l   #byte_DA2B, r3  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF42821  B1B5              movu.b  6[r3], r5
  FFF42823  EF14              mov.l   r1, r4
  FFF42825  75553F            cmp     #3Fh, r5 ; '?'
  FFF42828  2305              bltu.b  loc_FFF4282D  ; XREF OUT: 0xFFF4282D:loc_FFF4282D
  FFF4282A  7544F1            mov.l   #-0Fh, r4
loc_FFF4282D:
  ; XREF IN: 0xFFF42828(Code_Near_Jump)
  FFF4282D  5B41              movu.b  r4, r1
  FFF4282F  02                rts
