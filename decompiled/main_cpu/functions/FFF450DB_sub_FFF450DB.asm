; ============================================================================
; Function: sub_FFF450DB
; Address:  0xFFF450DB - 0xFFF450E9 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF463F2 (sub_FFF463A8) [Code_Near_Call]
; ============================================================================

sub_FFF450DB:
  ; XREF IN: 0xFFF463F2(Code_Near_Call)
  FFF450DB  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF450E1  F453              btst    #3, [r5].b
  FFF450E3  FCDB52            scgeu.l r5
  FFF450E6  EF51              mov.l   r5, r1
  FFF450E8  02                rts
