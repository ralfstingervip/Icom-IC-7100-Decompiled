; ============================================================================
; Function: sub_FFF0D2E8
; Address:  0xFFF0D2E8 - 0xFFF0D2FD (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D026 (sub_FFF0CFC1) [Code_Near_Call]
; ============================================================================

sub_FFF0D2E8:
  ; XREF IN: 0xFFF0D026(Code_Near_Call)
  FFF0D2E8  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0D2EE  5834              movu.b  [r3], r4
  FFF0D2F0  6154              cmp     #5, r4
  FFF0D2F2  1D                bne.s   loc_FFF0D2F7  ; XREF OUT: 0xFFF0D2F7:loc_FFF0D2F7
  FFF0D2F3  F81401            mov.b   #1, [r1]
  FFF0D2F6  0C                bra.s   loc_FFF0D2FA  ; XREF OUT: 0xFFF0D2FA:loc_FFF0D2FA
loc_FFF0D2F7:
  ; XREF IN: 0xFFF0D2F2(Code_Near_Jump)
  FFF0D2F7  F81400            mov.b   #0, [r1]
loc_FFF0D2FA:
  ; XREF IN: 0xFFF0D2F6(Code_Near_Jump)
  FFF0D2FA  6211              add     #1, r1
  FFF0D2FC  02                rts
