; ============================================================================
; Function: sub_FFF3CA6F
; Address:  0xFFF3CA6F - 0xFFF3CA7C (size=13 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF183BD (sub_FFF183BD) [Code_Near_Call]
; ============================================================================

sub_FFF3CA6F:
  ; XREF IN: 0xFFF81D70(Data_Offset), 0xFFF81D90(Data_Offset)
  FFF3CA6F  054EB9FD          bsr.a   sub_FFF183BD  ; XREF OUT: 0xFFF183BD:sub_FFF183BD
  FFF3CA73  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CA79  F056              bset    #6, [r5].b
  FFF3CA7B  02                rts
