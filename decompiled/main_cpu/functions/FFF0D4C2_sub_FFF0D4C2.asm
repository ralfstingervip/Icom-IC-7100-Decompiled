; ============================================================================
; Function: sub_FFF0D4C2
; Address:  0xFFF0D4C2 - 0xFFF0D4CA (size=28 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0D58E (sub_FFF0D4F9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF52433 (sub_FFF52433) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF0D4C2..0xFFF0D4CA ---
sub_FFF0D4C2:
  ; XREF IN: 0xFFF0D58E(Code_Near_Call)
  FFF0D4C2  5B11              movu.b  r1, r1
  FFF0D4C4  5B22              movu.b  r2, r2
  FFF0D4C6  047A2803          bra.a   loc_FFF3FD40  ; XREF OUT: 0xFFF3FD40:loc_FFF3FD40
; --- Chunk 0xFFF3FD40..0xFFF3FD54 ---
loc_FFF3FD40:
  ; XREF IN: 0xFFF0D4C6(Code_Near_Jump)
  FFF3FD40  7EA6              push.l  r6
  FFF3FD42  EF16              mov.l   r1, r6
  FFF3FD44  5B21              movu.b  r2, r1
  FFF3FD46  05ED2601          bsr.a   sub_FFF52433  ; XREF OUT: 0xFFF52433:sub_FFF52433
  FFF3FD4A  6101              cmp     #0, r1
  FFF3FD4C  13                beq.s   loc_FFF3FD4F  ; XREF OUT: 0xFFF3FD4F:loc_FFF3FD4F
  FFF3FD4D  6616              mov.l   #1, r6
loc_FFF3FD4F:
  ; XREF IN: 0xFFF3FD4C(Code_Near_Jump)
  FFF3FD4F  5B61              movu.b  r6, r1
  FFF3FD51  3F6601            rtsd    #4, r6-r6
