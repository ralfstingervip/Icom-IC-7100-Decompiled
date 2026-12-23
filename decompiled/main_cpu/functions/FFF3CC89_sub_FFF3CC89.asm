; ============================================================================
; Function: sub_FFF3CC89
; Address:  0xFFF3CC89 - 0xFFF3CC96 (size=13 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF183D3 (sub_FFF183D3) [Code_Near_Call]
; ============================================================================

sub_FFF3CC89:
  ; XREF IN: 0xFFF836B0(Data_Offset), 0xFFF836D0(Data_Offset)
  FFF3CC89  054AB7FD          bsr.a   sub_FFF183D3  ; XREF OUT: 0xFFF183D3:sub_FFF183D3
  FFF3CC8D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CC93  F056              bset    #6, [r5].b
  FFF3CC95  02                rts
