; ============================================================================
; Function: sub_FFF6FD12
; Address:  0xFFF6FD12 - 0xFFF6FD3E (size=44 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6F9F5 (sub_FFF6F81B) [Code_Near_Call]
;   <- 0xFFF6FB88 (sub_FFF6F9FF) [Code_Near_Call]
;   <- 0xFFF6FCF5 (sub_FFF6FC00) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6DDEA (sub_FFF6DDEA) [Code_Near_Call]
; ============================================================================

sub_FFF6FD12:
  ; XREF IN: 0xFFF6F9F5(Code_Near_Call), 0xFFF6FB88(Code_Near_Call), 0xFFF6FCF5(Code_Near_Call)
  FFF6FD12  6040              sub     #4, sp
  FFF6FD14  CF11              mov.b   r1, r1
  FFF6FD16  7501F9            cmp     #-7, r1
  FFF6FD19  201D              beq.b   loc_FFF6FD36  ; XREF OUT: 0xFFF6FD36:loc_FFF6FD36
  FFF6FD1B  7501F8            cmp     #-8, r1
  FFF6FD1E  201C              beq.b   loc_FFF6FD3A  ; XREF OUT: 0xFFF6FD3A:loc_FFF6FD3A
  FFF6FD20  F80600            mov.l   #0, 4+var_4[sp]
  FFF6FD23  EF01              mov.l   sp, r1
  FFF6FD25  05C5E0FF          bsr.a   sub_FFF6DDEA  ; XREF OUT: 0xFFF6DDEA:sub_FFF6DDEA
  FFF6FD29  EC05              mov.l   4+var_4[sp], r5
  FFF6FD2B  6115              cmp     #1, r5
  FFF6FD2D  2205              bgeu.b  loc_FFF6FD32  ; XREF OUT: 0xFFF6FD32:loc_FFF6FD32
  FFF6FD2F  6101              cmp     #0, r1
  FFF6FD31  15                beq.s   loc_FFF6FD36  ; XREF OUT: 0xFFF6FD36:loc_FFF6FD36
loc_FFF6FD32:
  ; XREF IN: 0xFFF6FD2D(Code_Near_Jump)
  FFF6FD32  6611              mov.l   #1, r1
  FFF6FD34  6701              rtsd    #1
loc_FFF6FD36:
  ; XREF IN: 0xFFF6FD19(Code_Near_Jump), 0xFFF6FD31(Code_Near_Jump)
  FFF6FD36  6621              mov.l   #2, r1
  FFF6FD38  6701              rtsd    #1
loc_FFF6FD3A:
  ; XREF IN: 0xFFF6FD1E(Code_Near_Jump)
  FFF6FD3A  6641              mov.l   #4, r1
  FFF6FD3C  6701              rtsd    #1
