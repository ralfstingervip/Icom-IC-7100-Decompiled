; ============================================================================
; Function: sub_FFF0845C
; Address:  0xFFF0845C - 0xFFF08471 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF34F20 (sub_FFF34F20) [Code_Near_Call]
; ============================================================================

sub_FFF0845C:
  ; XREF IN: 0xFFF08491(Data_Offset)
  FFF0845C  FB52BED50000      mov.l   #byte_D5BE, r5  ; XREF OUT: 0x0000D5BE:byte_D5BE
  FFF08462  C351              mov.b   r1, [r5]
  FFF08464  05BCCA02          bsr.a   sub_FFF34F20  ; XREF OUT: 0xFFF34F20:sub_FFF34F20
  FFF08468  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF0846E  F05E              bclr    #6, [r5].b
  FFF08470  02                rts
