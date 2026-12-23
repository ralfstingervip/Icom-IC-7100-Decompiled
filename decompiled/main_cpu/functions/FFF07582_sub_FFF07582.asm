; ============================================================================
; Function: sub_FFF07582
; Address:  0xFFF07582 - 0xFFF075B0 (size=46 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF077C5 (sub_FFF076D6) [Code_Near_Call]
;   <- 0xFFF077E0 (sub_FFF076D6) [Code_Near_Call]
;   <- 0xFFF077FB (sub_FFF076D6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AAED (sub_FFF1AAED) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
; ============================================================================

sub_FFF07582:
  ; XREF IN: 0xFFF077C5(Code_Near_Call), 0xFFF077E0(Code_Near_Call), 0xFFF077FB(Code_Near_Call)
  FFF07582  7EA6              push.l  r6
  FFF07584  6080              sub     #8, sp
  FFF07586  EF16              mov.l   r1, r6
  FFF07588  F80401            mov.b   #1, 8+var_8[sp]
  FFF0758B  FB12B180F9FF      mov.l   #unk_FFF980B1, r1  ; XREF OUT: 0xFFF980B1:unk_FFF980B1
  FFF07591  6673              mov.l   #7, r3
  FFF07593  EF62              mov.l   r6, r2
  FFF07595  05583501          bsr.a   sub_FFF1AAED  ; XREF OUT: 0xFFF1AAED:sub_FFF1AAED
  FFF07599  6101              cmp     #0, r1
  FFF0759B  200E              beq.b   loc_FFF075A9  ; XREF OUT: 0xFFF075A9:loc_FFF075A9
  FFF0759D  710101            add     #8+var_7, sp, r1
  FFF075A0  EF62              mov.l   r6, r2
  FFF075A2  05680505          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF075A6  F80400            mov.b   #0, 8+var_8[sp]
loc_FFF075A9:
  ; XREF IN: 0xFFF0759B(Code_Near_Jump)
  FFF075A9  EC01              mov.l   8+var_8[sp], r1
  FFF075AB  A80A              mov.l   8+var_4[sp], r2
  FFF075AD  3F6603            rtsd    #0Ch, r6-r6
