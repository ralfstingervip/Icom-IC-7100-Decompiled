; ============================================================================
; Function: sub_FFF1ABDB
; Address:  0xFFF1ABDB - 0xFFF1ABEE (size=19 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3A108 (sub_FFF3A0B5) [Code_Near_Call]
;   <- 0xFFF3EB1A (sub_FFF3EB0E) [Code_Near_Call]
;   <- 0xFFF3EB29 (sub_FFF3EB0E) [Code_Near_Call]
; ============================================================================

sub_FFF1ABDB:
  ; XREF IN: 0xFFF3A108(Code_Near_Call), 0xFFF3EB1A(Code_Near_Call), 0xFFF3EB29(Code_Near_Call)
  FFF1ABDB  2E0E              bra.b   loc_FFF1ABE9  ; XREF OUT: 0xFFF1ABE9:loc_FFF1ABE9
loc_FFF1ABDD:
  ; XREF IN: 0xFFF1ABEB(Code_Near_Jump)
  FFF1ABDD  5814              movu.b  [r1], r4
  FFF1ABDF  5825              movu.b  [r2], r5
  FFF1ABE1  6013              sub     #1, r3
  FFF1ABE3  FD2015            mov.b   r5, [r1+]
  FFF1ABE6  FD2024            mov.b   r4, [r2+]
loc_FFF1ABE9:
  ; XREF IN: 0xFFF1ABDB(Code_Near_Jump)
  FFF1ABE9  6103              cmp     #0, r3
  FFF1ABEB  21F2              bne.b   loc_FFF1ABDD  ; XREF OUT: 0xFFF1ABDD:loc_FFF1ABDD
  FFF1ABED  02                rts
