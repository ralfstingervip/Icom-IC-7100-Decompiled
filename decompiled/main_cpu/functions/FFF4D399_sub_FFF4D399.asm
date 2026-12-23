; ============================================================================
; Function: sub_FFF4D399
; Address:  0xFFF4D399 - 0xFFF4D3BE (size=37 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3C9D5 (sub_FFF3C9A1) [Code_Near_Call]
;   <- 0xFFF53535 (sub_FFF53526) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4FA8F (sub_FFF4FA8F) [Code_Near_Call]
;   -> 0xFFF4D11F (sub_FFF4D11F) [Code_Near_Call]
; ============================================================================

sub_FFF4D399:
  ; XREF IN: 0xFFF3C9D5(Code_Near_Call), 0xFFF53535(Code_Near_Call)
  FFF4D399  7EA6              push.l  r6
  FFF4D39B  6040              sub     #4, sp
  FFF4D39D  5B11              movu.b  r1, r1
  FFF4D39F  05F02600          bsr.a   sub_FFF4FA8F  ; XREF OUT: 0xFFF4FA8F:sub_FFF4FA8F
  FFF4D3A3  E301              mov.l   r1, 4+var_4[sp]
  FFF4D3A5  5805              movu.b  4+var_4[sp], r5
  FFF4D3A7  6606              mov.l   #0, r6
  FFF4D3A9  6125              cmp     #2, r5
  FFF4D3AB  210E              bne.b   loc_FFF4D3B9  ; XREF OUT: 0xFFF4D3B9:loc_FFF4D3B9
  FFF4D3AD  B809              movu.w  4+var_2[sp], r1
  FFF4D3AF  6602              mov.l   #0, r2
  FFF4D3B1  396EFD            bsr.w   sub_FFF4D11F  ; XREF OUT: 0xFFF4D11F:sub_FFF4D11F
  FFF4D3B4  6101              cmp     #0, r1
  FFF4D3B6  13                beq.s   loc_FFF4D3B9  ; XREF OUT: 0xFFF4D3B9:loc_FFF4D3B9
  FFF4D3B7  6616              mov.l   #1, r6
loc_FFF4D3B9:
  ; XREF IN: 0xFFF4D3AB(Code_Near_Jump), 0xFFF4D3B6(Code_Near_Jump)
  FFF4D3B9  EF61              mov.l   r6, r1
  FFF4D3BB  3F6602            rtsd    #8, r6-r6
