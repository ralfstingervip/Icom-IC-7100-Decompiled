; ============================================================================
; Function: sub_FFF45059
; Address:  0xFFF45059 - 0xFFF45086 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43DE3 (sub_FFF43BC1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF45059:
  ; XREF IN: 0xFFF43DE3(Code_Near_Call)
  FFF45059  7EA6              push.l  r6
  FFF4505B  EF16              mov.l   r1, r6
  FFF4505D  FB1282DC0000      mov.l   #byte_DC82, r1  ; XREF OUT: 0x0000DC82:byte_DC82
  FFF45063  66C3              mov.l   #0Ch, r3
  FFF45065  EF62              mov.l   r6, r2
  FFF45067  05946503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4506B  6101              cmp     #0, r1
  FFF4506D  2016              beq.b   loc_FFF45083  ; XREF OUT: 0xFFF45083:loc_FFF45083
  FFF4506F  FB1282DC0000      mov.l   #byte_DC82, r1  ; XREF OUT: 0x0000DC82:byte_DC82
  FFF45075  66C3              mov.l   #0Ch, r3
  FFF45077  EF62              mov.l   r6, r2
  FFF45079  7F8F              smovf
  FFF4507B  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45081  F055              bset    #5, [r5].b
loc_FFF45083:
  ; XREF IN: 0xFFF4506D(Code_Near_Jump)
  FFF45083  3F6601            rtsd    #4, r6-r6
