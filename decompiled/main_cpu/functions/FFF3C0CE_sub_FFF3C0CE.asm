; ============================================================================
; Function: sub_FFF3C0CE
; Address:  0xFFF3C0CE - 0xFFF3C0ED (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C13B (sub_FFF2C0EB) [Code_Near_Call]
; ============================================================================

sub_FFF3C0CE:
  ; XREF IN: 0xFFF2C13B(Code_Near_Call)
  FFF3C0CE  5F11              movu.w  r1, r1
  FFF3C0D0  7114DB            add     #-25h, r1, r4
  FFF3C0D3  FB525462F8FF      mov.l   #unk_FFF86254, r5  ; XREF OUT: 0xFFF86254:unk_FFF86254
  FFF3C0D9  751418            mul     #18h, r4
  FFF3C0DC  4B45              add     r4, r5
  FFF3C0DE  EC54              mov.l   [r5], r4
  FFF3C0E0  6104              cmp     #0, r4
  FFF3C0E2  15                beq.s   loc_FFF3C0E7  ; XREF OUT: 0xFFF3C0E7:loc_FFF3C0E7
  FFF3C0E3  EF21              mov.l   r2, r1
  FFF3C0E5  7F04              jmp     r4
loc_FFF3C0E7:
  ; XREF IN: 0xFFF3C0E2(Code_Near_Jump)
  FFF3C0E7  6601              mov.l   #0, r1
  FFF3C0E9  F82401            mov.b   #1, [r2]
  FFF3C0EC  02                rts
