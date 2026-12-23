; ============================================================================
; Function: sub_FFF07504
; Address:  0xFFF07504 - 0xFFF0752D (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0779D (sub_FFF076D6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
; ============================================================================

sub_FFF07504:
  ; XREF IN: 0xFFF0779D(Code_Near_Call)
  FFF07504  6E67              pushm   r6-r7
  FFF07506  6040              sub     #4, sp
  FFF07508  6612              mov.l   #1, r2
  FFF0750A  C302              mov.b   r2, 4+var_4[sp]
  FFF0750C  EF16              mov.l   r1, r6
  FFF0750E  EFF7              mov.l   r15, r7
  FFF07510  05C33501          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF07514  6101              cmp     #0, r1
  FFF07516  2012              beq.b   loc_FFF07528  ; XREF OUT: 0xFFF07528:loc_FFF07528
  FFF07518  5861              movu.b  [r6], r1
  FFF0751A  053E3401          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF0751E  755163            cmp     #63h, r1 ; 'c'
  FFF07521  2A07              bgt.b   loc_FFF07528  ; XREF OUT: 0xFFF07528:loc_FFF07528
  FFF07523  8009              mov.b   r1, 4+var_3[sp]
  FFF07525  F80400            mov.b   #0, 4+var_4[sp]
loc_FFF07528:
  ; XREF IN: 0xFFF07516(Code_Near_Jump), 0xFFF07521(Code_Near_Jump)
  FFF07528  D007              mov.w   4+var_4[sp], [r7]
  FFF0752A  3F6703            rtsd    #0Ch, r6-r7
