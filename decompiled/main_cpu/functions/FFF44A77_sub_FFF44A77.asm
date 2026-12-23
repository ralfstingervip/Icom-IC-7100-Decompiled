; ============================================================================
; Function: sub_FFF44A77
; Address:  0xFFF44A77 - 0xFFF44A95 (size=30 bytes, chunks=1)
; ============================================================================

sub_FFF44A77:
  FFF44A77  5825              movu.b  [r2], r5
  FFF44A79  EF13              mov.l   r1, r3
  FFF44A7B  7C65              btst    #6, r5
  FFF44A7D  FCDB41            scne.l  r4
  FFF44A80  7C35              btst    #3, r5
  FFF44A82  15                beq.s   loc_FFF44A87  ; XREF OUT: 0xFFF44A87:loc_FFF44A87
  FFF44A83  FD74D401          xor     #1, r4
loc_FFF44A87:
  ; XREF IN: 0xFFF44A82(Code_Near_Jump)
  FFF44A87  6C15              shll    #1, r5
  FFF44A89  6413              and     #1, r3
  FFF44A8B  4B45              add     r4, r5
  FFF44A8D  FC3743            xor     r4, r3
  FFF44A90  C325              mov.b   r5, [r2]
  FFF44A92  5B31              movu.b  r3, r1
  FFF44A94  02                rts
