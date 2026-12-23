; ============================================================================
; Function: sub_FFF6EAC2
; Address:  0xFFF6EAC2 - 0xFFF6EAEE (size=44 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6E902 (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6EA34 (sub_FFF6E90C) [Code_Near_Call]
;   <- 0xFFF6EAA5 (sub_FFF6EA3E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6DDEA (sub_FFF6DDEA) [Code_Near_Call]
; ============================================================================

sub_FFF6EAC2:
  ; XREF IN: 0xFFF6E902(Code_Near_Call), 0xFFF6EA34(Code_Near_Call), 0xFFF6EAA5(Code_Near_Call)
  FFF6EAC2  6040              sub     #4, sp
  FFF6EAC4  CF11              mov.b   r1, r1
  FFF6EAC6  7501F9            cmp     #-7, r1
  FFF6EAC9  201D              beq.b   loc_FFF6EAE6  ; XREF OUT: 0xFFF6EAE6:loc_FFF6EAE6
  FFF6EACB  7501F8            cmp     #-8, r1
  FFF6EACE  201C              beq.b   loc_FFF6EAEA  ; XREF OUT: 0xFFF6EAEA:loc_FFF6EAEA
  FFF6EAD0  F80600            mov.l   #0, 4+var_4[sp]
  FFF6EAD3  EF01              mov.l   sp, r1
  FFF6EAD5  0515F3FF          bsr.a   sub_FFF6DDEA  ; XREF OUT: 0xFFF6DDEA:sub_FFF6DDEA
  FFF6EAD9  EC05              mov.l   4+var_4[sp], r5
  FFF6EADB  6115              cmp     #1, r5
  FFF6EADD  2205              bgeu.b  loc_FFF6EAE2  ; XREF OUT: 0xFFF6EAE2:loc_FFF6EAE2
  FFF6EADF  6101              cmp     #0, r1
  FFF6EAE1  15                beq.s   loc_FFF6EAE6  ; XREF OUT: 0xFFF6EAE6:loc_FFF6EAE6
loc_FFF6EAE2:
  ; XREF IN: 0xFFF6EADD(Code_Near_Jump)
  FFF6EAE2  6611              mov.l   #1, r1
  FFF6EAE4  6701              rtsd    #1
loc_FFF6EAE6:
  ; XREF IN: 0xFFF6EAC9(Code_Near_Jump), 0xFFF6EAE1(Code_Near_Jump)
  FFF6EAE6  6621              mov.l   #2, r1
  FFF6EAE8  6701              rtsd    #1
loc_FFF6EAEA:
  ; XREF IN: 0xFFF6EACE(Code_Near_Jump)
  FFF6EAEA  6641              mov.l   #4, r1
  FFF6EAEC  6701              rtsd    #1
