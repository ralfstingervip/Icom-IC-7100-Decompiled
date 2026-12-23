; ============================================================================
; Function: sub_FFF2C146
; Address:  0xFFF2C146 - 0xFFF2C161 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C132 (sub_FFF2C0EB) [Code_Near_Call]
; ============================================================================

sub_FFF2C146:
  ; XREF IN: 0xFFF2C132(Code_Near_Call)
  FFF2C146  5F14              movu.w  r1, r4
  FFF2C148  FB52F0FAF7FF      mov.l   #byte_FFF7FAF0, r5; BE32 fn -> 0xFFF3413B  ; XREF OUT: 0xFFF7FAF0:byte_FFF7FAF0
  FFF2C14E  63C4              mul     #0Ch, r4
  FFF2C150  4B45              add     r4, r5
  FFF2C152  EC54              mov.l   [r5], r4
  FFF2C154  6104              cmp     #0, r4
  FFF2C156  15                beq.s   loc_FFF2C15B  ; XREF OUT: 0xFFF2C15B:loc_FFF2C15B
  FFF2C157  EF21              mov.l   r2, r1
  FFF2C159  7F04              jmp     r4
loc_FFF2C15B:
  ; XREF IN: 0xFFF2C156(Code_Near_Jump)
  FFF2C15B  6601              mov.l   #0, r1
  FFF2C15D  F82401            mov.b   #1, [r2]
  FFF2C160  02                rts
