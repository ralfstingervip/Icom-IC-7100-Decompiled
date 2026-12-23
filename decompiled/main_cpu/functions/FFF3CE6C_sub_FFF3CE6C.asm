; ============================================================================
; Function: sub_FFF3CE6C
; Address:  0xFFF3CE6C - 0xFFF3CE7A (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C7CB (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF3CE6C:
  ; XREF IN: 0xFFF1C7CB(Code_Near_Call)
  FFF3CE6C  FB1268C40000      mov.l   #byte_C468, r1  ; XREF OUT: 0x0000C468:byte_C468
  FFF3CE72  754350            mov.l   #50h, r3 ; 'P'
  FFF3CE75  6602              mov.l   #0, r2
  FFF3CE77  7F88              sstr.b
  FFF3CE79  02                rts
