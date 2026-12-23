; ============================================================================
; Function: sub_FFF6D753
; Address:  0xFFF6D753 - 0xFFF6D77F (size=44 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6D593 (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6D6C5 (sub_FFF6D59D) [Code_Near_Call]
;   <- 0xFFF6D736 (sub_FFF6D6CF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6DDEA (sub_FFF6DDEA) [Code_Near_Call]
; ============================================================================

sub_FFF6D753:
  ; XREF IN: 0xFFF6D593(Code_Near_Call), 0xFFF6D6C5(Code_Near_Call), 0xFFF6D736(Code_Near_Call)
  FFF6D753  6040              sub     #4, sp
  FFF6D755  CF11              mov.b   r1, r1
  FFF6D757  7501F9            cmp     #-7, r1
  FFF6D75A  201D              beq.b   loc_FFF6D777  ; XREF OUT: 0xFFF6D777:loc_FFF6D777
  FFF6D75C  7501F8            cmp     #-8, r1
  FFF6D75F  201C              beq.b   loc_FFF6D77B  ; XREF OUT: 0xFFF6D77B:loc_FFF6D77B
  FFF6D761  F80600            mov.l   #0, 4+var_4[sp]
  FFF6D764  EF01              mov.l   sp, r1
  FFF6D766  05840600          bsr.a   sub_FFF6DDEA  ; XREF OUT: 0xFFF6DDEA:sub_FFF6DDEA
  FFF6D76A  EC05              mov.l   4+var_4[sp], r5
  FFF6D76C  6115              cmp     #1, r5
  FFF6D76E  2205              bgeu.b  loc_FFF6D773  ; XREF OUT: 0xFFF6D773:loc_FFF6D773
  FFF6D770  6101              cmp     #0, r1
  FFF6D772  15                beq.s   loc_FFF6D777  ; XREF OUT: 0xFFF6D777:loc_FFF6D777
loc_FFF6D773:
  ; XREF IN: 0xFFF6D76E(Code_Near_Jump)
  FFF6D773  6611              mov.l   #1, r1
  FFF6D775  6701              rtsd    #1
loc_FFF6D777:
  ; XREF IN: 0xFFF6D75A(Code_Near_Jump), 0xFFF6D772(Code_Near_Jump)
  FFF6D777  6621              mov.l   #2, r1
  FFF6D779  6701              rtsd    #1
loc_FFF6D77B:
  ; XREF IN: 0xFFF6D75F(Code_Near_Jump)
  FFF6D77B  6641              mov.l   #4, r1
  FFF6D77D  6701              rtsd    #1
