; ============================================================================
; Function: sub_FFF07671
; Address:  0xFFF07671 - 0xFFF076AF (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF07715 (sub_FFF076D6) [Code_Near_Call]
; ============================================================================

sub_FFF07671:
  ; XREF IN: 0xFFF07715(Code_Near_Call)
  FFF07671  6080              sub     #8, sp
  FFF07673  FD3815            movu.b  [r1+], r5
  FFF07676  F80401            mov.b   #1, 8+var_8[sp]
  FFF07679  6125              cmp     #2, r5
  FFF0767B  282A              bge.b   loc_FFF076A5  ; XREF OUT: 0xFFF076A5:loc_FFF076A5
  FFF0767D  800D              mov.b   r5, 8+var_7[sp]
  FFF0767F  5815              movu.b  [r1], r5
  FFF07681  6A45              shar    #4, r5
  FFF07683  5B54              movu.b  r5, r4
  FFF07685  6124              cmp     #2, r4
  FFF07687  2A1E              bgt.b   loc_FFF076A5  ; XREF OUT: 0xFFF076A5:loc_FFF076A5
  FFF07689  FD3815            movu.b  [r1+], r5
  FFF0768C  8084              mov.b   r4, 8+var_6[sp]
  FFF0768E  64F5              and     #0Fh, r5
  FFF07690  6135              cmp     #3, r5
  FFF07692  2A13              bgt.b   loc_FFF076A5  ; XREF OUT: 0xFFF076A5:loc_FFF076A5
  FFF07694  808D              mov.b   r5, 8+var_5[sp]
  FFF07696  5815              movu.b  [r1], r5
  FFF07698  6A45              shar    #4, r5
  FFF0769A  5B54              movu.b  r5, r4
  FFF0769C  6124              cmp     #2, r4
  FFF0769E  2A07              bgt.b   loc_FFF076A5  ; XREF OUT: 0xFFF076A5:loc_FFF076A5
  FFF076A0  8104              mov.b   r4, 8+var_4[sp]
  FFF076A2  F80400            mov.b   #0, 8+var_8[sp]
loc_FFF076A5:
  ; XREF IN: 0xFFF0767B(Code_Near_Jump), 0xFFF07687(Code_Near_Jump), 0xFFF07692(Code_Near_Jump), 0xFFF0769E(Code_Near_Jump)
  FFF076A5  EF02              mov.l   sp, r2
  FFF076A7  EFF1              mov.l   r15, r1
  FFF076A9  6653              mov.l   #5, r3
  FFF076AB  7F8F              smovf
  FFF076AD  6702              rtsd    #2
