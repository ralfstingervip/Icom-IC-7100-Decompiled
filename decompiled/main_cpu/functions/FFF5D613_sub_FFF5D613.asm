; ============================================================================
; Function: sub_FFF5D613
; Address:  0xFFF5D613 - 0xFFF5D62F (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF112FF (sub_FFF112FF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5FAB7 (sub_FFF5FAB7) [Code_Near_Call]
; ============================================================================

sub_FFF5D613:
  ; XREF IN: 0xFFF112FF(Code_Near_Call)
  FFF5D613  FB5224160100      mov.l   #byte_11624, r5  ; XREF OUT: 0x00011624:byte_11624
  FFF5D619  5851              movu.b  [r5], r1
  FFF5D61B  6101              cmp     #0, r1
  FFF5D61D  17                beq.s   loc_FFF5D624  ; XREF OUT: 0xFFF5D624:loc_FFF5D624
  FFF5D61E  399924            bsr.w   sub_FFF5FAB7  ; XREF OUT: 0xFFF5FAB7:sub_FFF5FAB7
  FFF5D621  EF15              mov.l   r1, r5
  FFF5D623  09                bra.s   loc_FFF5D62C  ; XREF OUT: 0xFFF5D62C:loc_FFF5D62C
loc_FFF5D624:
  ; XREF IN: 0xFFF5D61D(Code_Near_Jump)
  FFF5D624  FB4250140000      mov.l   #byte_1450, r4  ; XREF OUT: 0x00001450:byte_1450
  FFF5D62A  B0CD              movu.b  3[r4], r5
loc_FFF5D62C:
  ; XREF IN: 0xFFF5D623(Code_Near_Jump)
  FFF5D62C  EF51              mov.l   r5, r1
  FFF5D62E  02                rts
