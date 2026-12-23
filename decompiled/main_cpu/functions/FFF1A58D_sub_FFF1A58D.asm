; ============================================================================
; Function: sub_FFF1A58D
; Address:  0xFFF1A58D - 0xFFF1A5C4 (size=55 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1A6F0 (sub_FFF1A6AC) [Code_Near_Call]
;   <- 0xFFF1A8EB (sub_FFF1A8D3) [Code_Near_Call]
; ============================================================================

sub_FFF1A58D:
  ; XREF IN: 0xFFF1A6F0(Code_Near_Call), 0xFFF1A8EB(Code_Near_Call)
  FFF1A58D  5B11              movu.b  r1, r1
  FFF1A58F  EF15              mov.l   r1, r5
  FFF1A591  6335              mul     #3, r5
  FFF1A593  5B22              movu.b  r2, r2
  FFF1A595  FB3242C10000      mov.l   #byte_C142, r3  ; XREF OUT: 0x0000C142:byte_C142
  FFF1A59B  4B25              add     r2, r5
  FFF1A59D  FEC534            movu.b  [r5, r3], r4
  FFF1A5A0  6141              cmp     #4, r1
  FFF1A5A2  210C              bne.b   loc_FFF1A5AE  ; XREF OUT: 0xFFF1A5AE:loc_FFF1A5AE
  FFF1A5A4  6214              add     #1, r4
  FFF1A5A6  5B45              movu.b  r4, r5
  FFF1A5A8  7615C800          mul     #0C8h, r5
  FFF1A5AC  2E15              bra.b   loc_FFF1A5C1  ; XREF OUT: 0xFFF1A5C1:loc_FFF1A5C1
loc_FFF1A5AE:
  ; XREF IN: 0xFFF1A5A2(Code_Near_Jump)
  FFF1A5AE  6194              cmp     #9, r4
  FFF1A5B0  2A0A              bgt.b   loc_FFF1A5BA  ; XREF OUT: 0xFFF1A5BA:loc_FFF1A5BA
  FFF1A5B2  6214              add     #1, r4
  FFF1A5B4  5B45              movu.b  r4, r5
  FFF1A5B6  751532            mul     #32h, r5 ; '2'
  FFF1A5B9  08                bra.s   loc_FFF1A5C1  ; XREF OUT: 0xFFF1A5C1:loc_FFF1A5C1
loc_FFF1A5BA:
  ; XREF IN: 0xFFF1A5B0(Code_Near_Jump)
  FFF1A5BA  6044              sub     #4, r4
  FFF1A5BC  5B45              movu.b  r4, r5
  FFF1A5BE  751564            mul     #64h, r5 ; 'd'
loc_FFF1A5C1:
  ; XREF IN: 0xFFF1A5AC(Code_Near_Jump), 0xFFF1A5B9(Code_Near_Jump)
  FFF1A5C1  5F51              movu.w  r5, r1
  FFF1A5C3  02                rts
