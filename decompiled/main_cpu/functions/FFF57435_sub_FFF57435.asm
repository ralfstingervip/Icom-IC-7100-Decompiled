; ============================================================================
; Function: sub_FFF57435
; Address:  0xFFF57435 - 0xFFF57443 (size=14 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF4D249 (sub_FFF4D23C) [Code_Near_Call]
;   <- 0xFFF4D7CE (sub_FFF4D7BF) [Code_Near_Call]
;   <- 0xFFF4DA37 (sub_FFF4DA2B) [Code_Near_Call]
;   <- 0xFFF57665 (sub_FFF57661) [Code_Near_Call]
;   <- 0xFFF576BC (sub_FFF576AD) [Code_Near_Call]
;   <- 0xFFF57832 (sub_FFF57811) [Code_Near_Call]
; ============================================================================

sub_FFF57435:
  ; XREF IN: 0xFFF4D249(Code_Near_Call), 0xFFF4D7CE(Code_Near_Call), 0xFFF4DA37(Code_Near_Call), 0xFFF57665(Code_Near_Call), 0xFFF576BC(Code_Near_Call), 0xFFF57832(Code_Near_Call)
  FFF57435  FB52B40F0000      mov.l   #byte_FB4, r5  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF5743B  A8DC              mov.l   0Ch[r5], r4
  FFF5743D  714549            add     #49h, r4, r5 ; 'I'
  FFF57440  5C51              movu.w  [r5], r1
  FFF57442  02                rts
