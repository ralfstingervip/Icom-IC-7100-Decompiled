; ============================================================================
; Function: sub_FFF630B5
; Address:  0xFFF630B5 - 0xFFF630C4 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF630B5:
  FFF630B5  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF630BB  F84405            mov.b   #5, [r4]
  FFF630BE  6681              mov.l   #8, r1
  FFF630C0  0490D5F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
