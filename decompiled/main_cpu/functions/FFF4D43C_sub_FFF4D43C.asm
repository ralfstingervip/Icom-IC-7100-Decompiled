; ============================================================================
; Function: sub_FFF4D43C
; Address:  0xFFF4D43C - 0xFFF4D466 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF533F2 (sub_FFF533BF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4FA8F (sub_FFF4FA8F) [Code_Near_Call]
;   -> 0xFFF4D36D (sub_FFF4D36D) [Code_Near_Call]
; ============================================================================

sub_FFF4D43C:
  ; XREF IN: 0xFFF533F2(Code_Near_Call)
  FFF4D43C  7EA6              push.l  r6
  FFF4D43E  6040              sub     #4, sp
  FFF4D440  EF16              mov.l   r1, r6
  FFF4D442  5B21              movu.b  r2, r1
  FFF4D444  054B2600          bsr.a   sub_FFF4FA8F  ; XREF OUT: 0xFFF4FA8F:sub_FFF4FA8F
  FFF4D448  E301              mov.l   r1, 4+var_4[sp]
  FFF4D44A  5805              movu.b  4+var_4[sp], r5
  FFF4D44C  6125              cmp     #2, r5
  FFF4D44E  200E              beq.b   loc_FFF4D45C  ; XREF OUT: 0xFFF4D45C:loc_FFF4D45C
  FFF4D450  EF61              mov.l   r6, r1
  FFF4D452  6683              mov.l   #8, r3
  FFF4D454  754220            mov.l   #20h, r2 ; ' '
  FFF4D457  7F88              sstr.b
  FFF4D459  3F6602            rtsd    #8, r6-r6
loc_FFF4D45C:
  ; XREF IN: 0xFFF4D44E(Code_Near_Jump)
  FFF4D45C  B80A              movu.w  4+var_2[sp], r2
  FFF4D45E  EF61              mov.l   r6, r1
  FFF4D460  390DFF            bsr.w   sub_FFF4D36D  ; XREF OUT: 0xFFF4D36D:sub_FFF4D36D
  FFF4D463  3F6602            rtsd    #8, r6-r6
