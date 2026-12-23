; ============================================================================
; Function: sub_FFF4D3C2
; Address:  0xFFF4D3C2 - 0xFFF4D3DF (size=29 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D06D (sub_FFF4D069) [Code_Near_Call]
;   <- 0xFFF53216 (sub_FFF53209) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4FA8F (sub_FFF4FA8F) [Code_Near_Call]
; ============================================================================

sub_FFF4D3C2:
  ; XREF IN: 0xFFF4D06D(Code_Near_Call), 0xFFF53216(Code_Near_Call)
  FFF4D3C2  7EA6              push.l  r6
  FFF4D3C4  6040              sub     #4, sp
  FFF4D3C6  5B11              movu.b  r1, r1
  FFF4D3C8  05C72600          bsr.a   sub_FFF4FA8F  ; XREF OUT: 0xFFF4FA8F:sub_FFF4FA8F
  FFF4D3CC  E301              mov.l   r1, 4+var_4[sp]
  FFF4D3CE  5805              movu.b  4+var_4[sp], r5
  FFF4D3D0  FB6EFFFF00        mov.l   #byte_FFFF, r6  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF4D3D5  6125              cmp     #2, r5
  FFF4D3D7  1B                bne.s   loc_FFF4D3DA  ; XREF OUT: 0xFFF4D3DA:loc_FFF4D3DA
  FFF4D3D8  B80E              movu.w  4+var_2[sp], r6
loc_FFF4D3DA:
  ; XREF IN: 0xFFF4D3D7(Code_Near_Jump)
  FFF4D3DA  EF61              mov.l   r6, r1
  FFF4D3DC  3F6602            rtsd    #8, r6-r6
