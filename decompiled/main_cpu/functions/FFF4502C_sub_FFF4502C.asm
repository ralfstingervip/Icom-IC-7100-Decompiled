; ============================================================================
; Function: sub_FFF4502C
; Address:  0xFFF4502C - 0xFFF45059 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43DD9 (sub_FFF43BC1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF4502C:
  ; XREF IN: 0xFFF43DD9(Code_Near_Call)
  FFF4502C  7EA6              push.l  r6
  FFF4502E  EF16              mov.l   r1, r6
  FFF45030  FB127ADC0000      mov.l   #byte_DC7A, r1  ; XREF OUT: 0x0000DC7A:byte_DC7A
  FFF45036  6683              mov.l   #8, r3
  FFF45038  EF62              mov.l   r6, r2
  FFF4503A  05C16503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4503E  6101              cmp     #0, r1
  FFF45040  2016              beq.b   loc_FFF45056  ; XREF OUT: 0xFFF45056:loc_FFF45056
  FFF45042  FB127ADC0000      mov.l   #byte_DC7A, r1  ; XREF OUT: 0x0000DC7A:byte_DC7A
  FFF45048  6683              mov.l   #8, r3
  FFF4504A  EF62              mov.l   r6, r2
  FFF4504C  7F8F              smovf
  FFF4504E  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45054  F055              bset    #5, [r5].b
loc_FFF45056:
  ; XREF IN: 0xFFF45040(Code_Near_Jump)
  FFF45056  3F6601            rtsd    #4, r6-r6
