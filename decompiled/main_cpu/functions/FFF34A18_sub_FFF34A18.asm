; ============================================================================
; Function: sub_FFF34A18
; Address:  0xFFF34A18 - 0xFFF34A29 (size=17 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF34A18:
  ; XREF IN: 0xFFF7FDC8(Data_Offset)
  FFF34A18  6603              mov.l   #0, r3
  FFF34A1A  FB22044AF3FF      mov.l   #sub_FFF34A04, r2  ; XREF OUT: 0xFFF34A04:sub_FFF34A04
  FFF34A20  EF34              mov.l   r3, r4
  FFF34A22  754151            mov.l   #51h, r1 ; 'Q'
  FFF34A25  0448C5FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
