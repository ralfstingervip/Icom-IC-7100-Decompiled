; ============================================================================
; Function: sub_FFF112FF
; Address:  0xFFF112FF - 0xFFF11319 (size=26 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5D613 (sub_FFF5D613) [Code_Near_Call]
; ============================================================================

sub_FFF112FF:
  ; XREF IN: 0xFFF7E444(Data_Offset)
  FFF112FF  0514C304          bsr.a   sub_FFF5D613  ; XREF OUT: 0xFFF5D613:sub_FFF5D613
  FFF11303  EF15              mov.l   r1, r5
  FFF11305  76159600          mul     #96h, r5
  FFF11309  FD7885FF00        div     #0FFh, r5
  FFF1130E  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF11314  CB451F03          mov.b   r5, 31Fh[r4]
  FFF11318  02                rts
