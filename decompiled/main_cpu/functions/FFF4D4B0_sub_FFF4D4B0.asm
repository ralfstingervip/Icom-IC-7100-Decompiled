; ============================================================================
; Function: sub_FFF4D4B0
; Address:  0xFFF4D4B0 - 0xFFF4D4CD (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CF52 (sub_FFF4CF29) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4FA9E (sub_FFF4FA9E) [Code_Near_Call]
; ============================================================================

sub_FFF4D4B0:
  ; XREF IN: 0xFFF4CF52(Code_Near_Call)
  FFF4D4B0  7EA6              push.l  r6
  FFF4D4B2  6040              sub     #4, sp
  FFF4D4B4  5B11              movu.b  r1, r1
  FFF4D4B6  05E82500          bsr.a   sub_FFF4FA9E  ; XREF OUT: 0xFFF4FA9E:sub_FFF4FA9E
  FFF4D4BA  E301              mov.l   r1, 4+var_4[sp]
  FFF4D4BC  5805              movu.b  4+var_4[sp], r5
  FFF4D4BE  FB6EFFFF00        mov.l   #byte_FFFF, r6  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF4D4C3  6125              cmp     #2, r5
  FFF4D4C5  1B                bne.s   loc_FFF4D4C8  ; XREF OUT: 0xFFF4D4C8:loc_FFF4D4C8
  FFF4D4C6  B80E              movu.w  4+var_2[sp], r6
loc_FFF4D4C8:
  ; XREF IN: 0xFFF4D4C5(Code_Near_Jump)
  FFF4D4C8  EF61              mov.l   r6, r1
  FFF4D4CA  3F6602            rtsd    #8, r6-r6
