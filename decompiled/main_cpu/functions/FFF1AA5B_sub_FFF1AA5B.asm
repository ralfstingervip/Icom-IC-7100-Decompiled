; ============================================================================
; Function: sub_FFF1AA5B
; Address:  0xFFF1AA5B - 0xFFF1AA71 (size=22 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF227A2 (sub_FFF22762) [Code_Near_Call]
;   <- 0xFFF22892 (sub_FFF2283B) [Code_Near_Call]
;   <- 0xFFF22916 (sub_FFF228EB) [Code_Near_Call]
;   <- 0xFFF2D51F (sub_FFF2D4F9) [Code_Near_Call]
;   <- 0xFFF2D5C5 (sub_FFF2D54C) [Code_Near_Call]
;   <- 0xFFF2DB93 (sub_FFF2DAAE) [Code_Near_Call]
;   <- 0xFFF2DBFF (sub_FFF2DBDA) [Code_Near_Call]
;   <- 0xFFF2DC67 (sub_FFF2DC36) [Code_Near_Call]
;   <- 0xFFF2DCCC (sub_FFF2DC9D) [Code_Near_Call]
;   <- 0xFFF2DD28 (sub_FFF2DCFC) [Code_Near_Call]
; ============================================================================

sub_FFF1AA5B:
  ; XREF IN: 0xFFF227A2(Code_Near_Call), 0xFFF22892(Code_Near_Call), 0xFFF22916(Code_Near_Call), 0xFFF2D51F(Code_Near_Call), 0xFFF2D5C5(Code_Near_Call), 0xFFF2DB93(Code_Near_Call), 0xFFF2DBFF(Code_Near_Call), 0xFFF2DC67(Code_Near_Call), ... (+2)
  FFF1AA5B  2E11              bra.b   loc_FFF1AA6C  ; XREF OUT: 0xFFF1AA6C:loc_FFF1AA6C
loc_FFF1AA5D:
  ; XREF IN: 0xFFF1AA6E(Code_Near_Jump)
  FFF1AA5D  FD3825            movu.b  [r2+], r5
  FFF1AA60  6013              sub     #1, r3
  FFF1AA62  FD3824            movu.b  [r2+], r4
  FFF1AA65  6C45              shll    #4, r5
  FFF1AA67  4B45              add     r4, r5
  FFF1AA69  FD2015            mov.b   r5, [r1+]
loc_FFF1AA6C:
  ; XREF IN: 0xFFF1AA5B(Code_Near_Jump)
  FFF1AA6C  6103              cmp     #0, r3
  FFF1AA6E  21EF              bne.b   loc_FFF1AA5D  ; XREF OUT: 0xFFF1AA5D:loc_FFF1AA5D
  FFF1AA70  02                rts
