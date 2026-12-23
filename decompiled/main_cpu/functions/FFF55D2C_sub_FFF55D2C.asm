; ============================================================================
; Function: sub_FFF55D2C
; Address:  0xFFF55D2C - 0xFFF55D37 (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF550C2 (sub_FFF550BC) [Code_Near_Call]
;   <- 0xFFF5515D (sub_FFF55150) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5BBC8 (sub_FFF5BBC8) [Code_Near_Call]
; ============================================================================

sub_FFF55D2C:
  ; XREF IN: 0xFFF550C2(Code_Near_Call), 0xFFF5515D(Code_Near_Call)
  FFF55D2C  059C5E00          bsr.a   sub_FFF5BBC8  ; XREF OUT: 0xFFF5BBC8:sub_FFF5BBC8
  FFF55D30  755164            cmp     #64h, r1 ; 'd'
  FFF55D33  FCDB13            scltu.l r1
  FFF55D36  02                rts
