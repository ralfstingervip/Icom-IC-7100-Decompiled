; ============================================================================
; Function: sub_FFF3C334
; Address:  0xFFF3C334 - 0xFFF3C35B (size=39 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF093CB (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0941F (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09951 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF3BE9E (sub_FFF3BE81) [Code_Near_Call]
;   <- 0xFFF3C361 (sub_FFF3C35B) [Code_Near_Call]
; ============================================================================

sub_FFF3C334:
  ; XREF IN: 0xFFF093CB(Code_Near_Call), 0xFFF0941F(Code_Near_Call), 0xFFF09951(Code_Near_Call), 0xFFF3BE9E(Code_Near_Call), 0xFFF3C361(Code_Near_Call)
  FFF3C334  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C33A  595425            movu.b  25h[r5], r4
  FFF3C33D  6602              mov.l   #0, r2
  FFF3C33F  5F11              movu.w  r1, r1
loc_FFF3C341:
  ; XREF IN: 0xFFF3C354(Code_Near_Jump)
  FFF3C341  6104              cmp     #0, r4
  FFF3C343  2015              beq.b   loc_FFF3C358  ; XREF OUT: 0xFFF3C358:loc_FFF3C358
  FFF3C345  6014              sub     #1, r4
  FFF3C347  FB32E0C00000      mov.l   #byte_C0E0, r3  ; XREF OUT: 0x0000C0E0:byte_C0E0
  FFF3C34D  5B44              movu.b  r4, r4
  FFF3C34F  FED435            movu.w  [r4, r3], r5
  FFF3C352  4715              cmp     r1, r5
  FFF3C354  21ED              bne.b   loc_FFF3C341  ; XREF OUT: 0xFFF3C341:loc_FFF3C341
  FFF3C356  6612              mov.l   #1, r2
loc_FFF3C358:
  ; XREF IN: 0xFFF3C343(Code_Near_Jump)
  FFF3C358  EF21              mov.l   r2, r1
  FFF3C35A  02                rts
