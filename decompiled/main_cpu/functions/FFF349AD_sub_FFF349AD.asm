; ============================================================================
; Function: sub_FFF349AD
; Address:  0xFFF349AD - 0xFFF349BE (size=17 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF349AD:
  ; XREF IN: 0xFFF7FDEC(Data_Offset)
  FFF349AD  6603              mov.l   #0, r3
  FFF349AF  FB229149F3FF      mov.l   #sub_FFF34991, r2  ; XREF OUT: 0xFFF34991:sub_FFF34991
  FFF349B5  EF34              mov.l   r3, r4
  FFF349B7  754150            mov.l   #50h, r1 ; 'P'
  FFF349BA  04B3C5FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
