; ============================================================================
; Function: sub_FFF4F2E6
; Address:  0xFFF4F2E6 - 0xFFF4F2FB (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4E9E9 (sub_FFF4E93D) [Code_Near_Call]
; ============================================================================

sub_FFF4F2E6:
  ; XREF IN: 0xFFF4E9E9(Code_Near_Call)
  FFF4F2E6  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF4F2EC  F455              btst    #5, [r5].b
  FFF4F2EE  200C              beq.b   loc_FFF4F2FA  ; XREF OUT: 0xFFF4F2FA:loc_FFF4F2FA
  FFF4F2F0  F05D              bclr    #5, [r5].b
  FFF4F2F2  FB52E5E60000      mov.l   #byte_E6E5, r5  ; XREF OUT: 0x0000E6E5:byte_E6E5
  FFF4F2F8  F056              bset    #6, [r5].b
loc_FFF4F2FA:
  ; XREF IN: 0xFFF4F2EE(Code_Near_Jump)
  FFF4F2FA  02                rts
