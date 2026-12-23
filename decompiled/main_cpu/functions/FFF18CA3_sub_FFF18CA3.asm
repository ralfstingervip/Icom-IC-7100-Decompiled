; ============================================================================
; Function: sub_FFF18CA3
; Address:  0xFFF18CA3 - 0xFFF18CB1 (size=14 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF18D41 (sub_FFF18CB1) [Code_Near_Call]
;   <- 0xFFF36B39 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36BBC (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A438 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A4F4 (sub_FFF3A24B) [Code_Near_Call]
; ============================================================================

sub_FFF18CA3:
  ; XREF IN: 0xFFF18D41(Code_Near_Call), 0xFFF36B39(Code_Near_Call), 0xFFF36BBC(Code_Near_Call), 0xFFF3A438(Code_Near_Call), 0xFFF3A4F4(Code_Near_Call)
  FFF18CA3  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF18CA9  F457              btst    #7, [r5].b
  FFF18CAB  FCDB52            scgeu.l r5
  FFF18CAE  EF51              mov.l   r5, r1
  FFF18CB0  02                rts
