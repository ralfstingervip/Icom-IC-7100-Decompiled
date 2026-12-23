; ============================================================================
; Function: sub_FFF1A68E
; Address:  0xFFF1A68E - 0xFFF1A6AC (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF08C1A (sub_FFF08BBB) [Code_Near_Call]
;   <- 0xFFF237FF (sub_FFF237C0) [Code_Near_Call]
; ============================================================================

sub_FFF1A68E:
  ; XREF IN: 0xFFF08C1A(Code_Near_Call), 0xFFF237FF(Code_Near_Call)
  FFF1A68E  5B22              movu.b  r2, r2
  FFF1A690  5B15              movu.b  r1, r5
  FFF1A692  6C12              shll    #1, r2
  FFF1A694  6365              mul     #6, r5
  FFF1A696  FB3259C10000      mov.l   #byte_C159, r3  ; XREF OUT: 0x0000C159:byte_C159
  FFF1A69C  4B52              add     r5, r2
  FFF1A69E  4B23              add     r2, r3
  FFF1A6A0  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1A6A6  F83500            mov.w   #0, [r3]
  FFF1A6A9  F054              bset    #4, [r5].b
  FFF1A6AB  02                rts
