; ============================================================================
; Function: sub_FFF659C9
; Address:  0xFFF659C9 - 0xFFF659E5 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6588A (sub_FFF6587F) [Code_Near_Call]
; ============================================================================

sub_FFF659C9:
  ; XREF IN: 0xFFF6588A(Code_Near_Call)
  FFF659C9  6601              mov.l   #0, r1
  FFF659CB  754210            mov.l   #10h, r2
  FFF659CE  FB32E478F8FF      mov.l   #unk_FFF878E4, r3  ; XREF OUT: 0xFFF878E4:unk_FFF878E4
loc_FFF659D4:
  ; XREF IN: 0xFFF659E2(Code_Near_Jump)
  FFF659D4  EC35              mov.l   [r3], r5
  FFF659D6  5854              movu.b  [r5], r4
  FFF659D8  6104              cmp     #0, r4
  FFF659DA  14                beq.s   loc_FFF659DE  ; XREF OUT: 0xFFF659DE:loc_FFF659DE
  FFF659DB  6611              mov.l   #1, r1
  FFF659DD  02                rts
loc_FFF659DE:
  ; XREF IN: 0xFFF659DA(Code_Near_Jump)
  FFF659DE  6283              add     #8, r3
  FFF659E0  6012              sub     #1, r2
  FFF659E2  21F2              bne.b   loc_FFF659D4  ; XREF OUT: 0xFFF659D4:loc_FFF659D4
  FFF659E4  02                rts
