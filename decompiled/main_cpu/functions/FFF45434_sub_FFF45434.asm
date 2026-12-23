; ============================================================================
; Function: sub_FFF45434
; Address:  0xFFF45434 - 0xFFF45449 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24C49 (sub_FFF24B9F) [Code_Near_Call]
; ============================================================================

sub_FFF45434:
  ; XREF IN: 0xFFF24C49(Code_Near_Call)
  FFF45434  FB52E0DB0000      mov.l   #byte_DBE0, r5  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF4543A  6601              mov.l   #0, r1
  FFF4543C  F451              btst    #1, [r5].b
  FFF4543E  10                beq.s   loc_FFF45446  ; XREF OUT: 0xFFF45446:loc_FFF45446
  FFF4543F  F455              btst    #5, [r5].b
  FFF45441  FCDB52            scgeu.l r5
  FFF45444  EF51              mov.l   r5, r1
loc_FFF45446:
  ; XREF IN: 0xFFF4543E(Code_Near_Jump)
  FFF45446  5B11              movu.b  r1, r1
  FFF45448  02                rts
