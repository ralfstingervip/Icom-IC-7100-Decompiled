; ============================================================================
; Function: sub_FFF073EA
; Address:  0xFFF073EA - 0xFFF07414 (size=42 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF084B3 (sub_FFF08499) [Code_Near_Call]
;   <- 0xFFF08541 (sub_FFF084DF) [Code_Near_Call]
;   <- 0xFFF085BA (sub_FFF0855F) [Code_Near_Call]
;   <- 0xFFF0866A (sub_FFF0860D) [Code_Near_Call]
;   <- 0xFFF08DAD (sub_FFF08D70) [Code_Near_Call]
;   <- 0xFFF08FF1 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF091F4 (sub_FFF0911D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
; ============================================================================

sub_FFF073EA:
  ; XREF IN: 0xFFF084B3(Code_Near_Call), 0xFFF08541(Code_Near_Call), 0xFFF085BA(Code_Near_Call), 0xFFF0866A(Code_Near_Call), 0xFFF08DAD(Code_Near_Call), 0xFFF08FF1(Code_Near_Call), 0xFFF091F4(Code_Near_Call)
  FFF073EA  6E67              pushm   r6-r7
  FFF073EC  6040              sub     #4, sp
  FFF073EE  F80401            mov.b   #1, 4+var_4[sp]
  FFF073F1  6622              mov.l   #2, r2
  FFF073F3  EF16              mov.l   r1, r6
  FFF073F5  EFF7              mov.l   r15, r7
  FFF073F7  05DC3601          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF073FB  6101              cmp     #0, r1
  FFF073FD  2012              beq.b   loc_FFF0740F  ; XREF OUT: 0xFFF0740F:loc_FFF0740F
  FFF073FF  EF61              mov.l   r6, r1
  FFF07401  056A3501          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF07405  7551FF            cmp     #-1, r1
  FFF07408  2A07              bgt.b   loc_FFF0740F  ; XREF OUT: 0xFFF0740F:loc_FFF0740F
  FFF0740A  8009              mov.b   r1, 4+var_3[sp]
  FFF0740C  F80400            mov.b   #0, 4+var_4[sp]
loc_FFF0740F:
  ; XREF IN: 0xFFF073FD(Code_Near_Jump), 0xFFF07408(Code_Near_Jump)
  FFF0740F  D007              mov.w   4+var_4[sp], [r7]
  FFF07411  3F6703            rtsd    #0Ch, r6-r7
