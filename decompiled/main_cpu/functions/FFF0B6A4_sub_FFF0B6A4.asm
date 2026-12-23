; ============================================================================
; Function: sub_FFF0B6A4
; Address:  0xFFF0B6A4 - 0xFFF0B6B3 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0AC44 (sub_FFF0AC37) [Code_Near_Call]
; ============================================================================

sub_FFF0B6A4:
  ; XREF IN: 0xFFF0AC44(Code_Near_Call), 0xFFF7DC48(Data_Offset)
  FFF0B6A4  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0B6AA  F457              btst    #7, [r5].b
  FFF0B6AC  FCDB52            scgeu.l r5
  FFF0B6AF  FD2015            mov.b   r5, [r1+]
  FFF0B6B2  02                rts
