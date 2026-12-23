; ============================================================================
; Function: sub_FFF3F6A2
; Address:  0xFFF3F6A2 - 0xFFF3F6B0 (size=14 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF0842A (sub_FFF08408) [Code_Near_Call]
;   <- 0xFFF086AE (sub_FFF086A4) [Code_Near_Call]
;   <- 0xFFF0A730 (sub_FFF0A730) [Code_Near_Jump]
;   <- 0xFFF1EFDD (sub_FFF1EFDD) [Code_Near_Call]
;   <- 0xFFF36673 (sub_FFF36673) [Code_Near_Call]
;   <- 0xFFF36685 (sub_FFF36683) [Code_Near_Call]
; ============================================================================

sub_FFF3F6A2:
  ; XREF IN: 0xFFF0842A(Code_Near_Call), 0xFFF086AE(Code_Near_Call), 0xFFF0A730(Code_Near_Jump), 0xFFF1EFDD(Code_Near_Call), 0xFFF36673(Code_Near_Call), 0xFFF36685(Code_Near_Call)
  FFF3F6A2  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F6A8  F457              btst    #7, [r5].b
  FFF3F6AA  FCDB52            scgeu.l r5
  FFF3F6AD  EF51              mov.l   r5, r1
  FFF3F6AF  02                rts
