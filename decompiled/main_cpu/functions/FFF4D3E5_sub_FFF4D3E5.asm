; ============================================================================
; Function: sub_FFF4D3E5
; Address:  0xFFF4D3E5 - 0xFFF4D411 (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF533FA (sub_FFF533BF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4FA8F (sub_FFF4FA8F) [Code_Near_Call]
;   -> 0xFFF58E4E (sub_FFF58E4E) [Code_Near_Call]
; ============================================================================

sub_FFF4D3E5:
  ; XREF IN: 0xFFF533FA(Code_Near_Call)
  FFF4D3E5  7EA6              push.l  r6
  FFF4D3E7  6040              sub     #4, sp
  FFF4D3E9  EF16              mov.l   r1, r6
  FFF4D3EB  5B21              movu.b  r2, r1
  FFF4D3ED  05A22600          bsr.a   sub_FFF4FA8F  ; XREF OUT: 0xFFF4FA8F:sub_FFF4FA8F
  FFF4D3F1  E301              mov.l   r1, 4+var_4[sp]
  FFF4D3F3  5805              movu.b  4+var_4[sp], r5
  FFF4D3F5  6125              cmp     #2, r5
  FFF4D3F7  200F              beq.b   loc_FFF4D406  ; XREF OUT: 0xFFF4D406:loc_FFF4D406
  FFF4D3F9  EF61              mov.l   r6, r1
  FFF4D3FB  754310            mov.l   #10h, r3
  FFF4D3FE  754220            mov.l   #20h, r2 ; ' '
  FFF4D401  7F88              sstr.b
  FFF4D403  3F6602            rtsd    #8, r6-r6
loc_FFF4D406:
  ; XREF IN: 0xFFF4D3F7(Code_Near_Jump)
  FFF4D406  B80A              movu.w  4+var_2[sp], r2
  FFF4D408  EF61              mov.l   r6, r1
  FFF4D40A  0544BA00          bsr.a   sub_FFF58E4E  ; XREF OUT: 0xFFF58E4E:sub_FFF58E4E
  FFF4D40E  3F6602            rtsd    #8, r6-r6
