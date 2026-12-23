; ============================================================================
; Function: sub_FFF0E4D1
; Address:  0xFFF0E4D1 - 0xFFF0E4E0 (size=15 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF05A94 (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF0E4F0 (sub_FFF0E4E0) [Code_Near_Jump]
;   <- 0xFFF0F996 (sub_FFF0F95F) [Code_Near_Call]
;   <- 0xFFF0F9EC (sub_FFF0F95F) [Code_Near_Call]
;   <- 0xFFF0FA2A (sub_FFF0F95F) [Code_Near_Call]
;   <- 0xFFF10BA2 (sub_FFF10B63) [Code_Near_Call]
;   <- 0xFFF229CF (sub_FFF229AE) [Code_Near_Call]
;   <- 0xFFF3ED0B (sub_FFF3EC8D) [Code_Near_Call]
; ============================================================================

sub_FFF0E4D1:
  ; XREF IN: 0xFFF05A94(Code_Near_Call), 0xFFF0E4F0(Code_Near_Jump), 0xFFF0F996(Code_Near_Call), 0xFFF0F9EC(Code_Near_Call), 0xFFF0FA2A(Code_Near_Call), 0xFFF10BA2(Code_Near_Call), 0xFFF229CF(Code_Near_Call), 0xFFF3ED0B(Code_Near_Call)
  FFF0E4D1  5B33              movu.b  r3, r3
  FFF0E4D3  EC14              mov.l   [r1], r4
  FFF0E4D5  6103              cmp     #0, r3
  FFF0E4D7  14                beq.s   loc_FFF0E4DB  ; XREF OUT: 0xFFF0E4DB:loc_FFF0E4DB
  FFF0E4D8  4B24              add     r2, r4
  FFF0E4DA  0B                bra.s   loc_FFF0E4DD  ; XREF OUT: 0xFFF0E4DD:loc_FFF0E4DD
loc_FFF0E4DB:
  ; XREF IN: 0xFFF0E4D7(Code_Near_Jump)
  FFF0E4DB  4324              sub     r2, r4
loc_FFF0E4DD:
  ; XREF IN: 0xFFF0E4DA(Code_Near_Jump)
  FFF0E4DD  E314              mov.l   r4, [r1]
  FFF0E4DF  02                rts
