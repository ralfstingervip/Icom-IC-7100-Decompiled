; ============================================================================
; Function: sub_FFF4D576
; Address:  0xFFF4D576 - 0xFFF4D5AA (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5342F (sub_FFF533BF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4FA9E (sub_FFF4FA9E) [Code_Near_Call]
;   -> 0xFFF4D508 (sub_FFF4D508) [Code_Near_Call]
; ============================================================================

sub_FFF4D576:
  ; XREF IN: 0xFFF5342F(Code_Near_Call)
  FFF4D576  6E67              pushm   r6-r7
  FFF4D578  6040              sub     #4, sp
  FFF4D57A  5B26              movu.b  r2, r6
  FFF4D57C  EF17              mov.l   r1, r7
  FFF4D57E  EF61              mov.l   r6, r1
  FFF4D580  051E2500          bsr.a   sub_FFF4FA9E  ; XREF OUT: 0xFFF4FA9E:sub_FFF4FA9E
  FFF4D584  E301              mov.l   r1, 4+var_4[sp]
  FFF4D586  5805              movu.b  4+var_4[sp], r5
  FFF4D588  6125              cmp     #2, r5
  FFF4D58A  2016              beq.b   loc_FFF4D5A0  ; XREF OUT: 0xFFF4D5A0:loc_FFF4D5A0
  FFF4D58C  6115              cmp     #1, r5
  FFF4D58E  2012              beq.b   loc_FFF4D5A0  ; XREF OUT: 0xFFF4D5A0:loc_FFF4D5A0
  FFF4D590  6135              cmp     #3, r5
  FFF4D592  200E              beq.b   loc_FFF4D5A0  ; XREF OUT: 0xFFF4D5A0:loc_FFF4D5A0
  FFF4D594  EF71              mov.l   r7, r1
  FFF4D596  6683              mov.l   #8, r3
  FFF4D598  754220            mov.l   #20h, r2 ; ' '
  FFF4D59B  7F88              sstr.b
  FFF4D59D  3F6703            rtsd    #0Ch, r6-r7
loc_FFF4D5A0:
  ; XREF IN: 0xFFF4D58A(Code_Near_Jump), 0xFFF4D58E(Code_Near_Jump), 0xFFF4D592(Code_Near_Jump)
  FFF4D5A0  EF71              mov.l   r7, r1
  FFF4D5A2  EF62              mov.l   r6, r2
  FFF4D5A4  3964FF            bsr.w   sub_FFF4D508  ; XREF OUT: 0xFFF4D508:sub_FFF4D508
  FFF4D5A7  3F6703            rtsd    #0Ch, r6-r7
