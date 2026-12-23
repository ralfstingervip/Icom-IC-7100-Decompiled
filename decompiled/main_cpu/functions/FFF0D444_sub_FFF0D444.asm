; ============================================================================
; Function: sub_FFF0D444
; Address:  0xFFF0D444 - 0xFFF0D47F (size=59 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0D40E (sub_FFF0D3E6) [Code_Near_Call]
;   <- 0xFFF0D5EA (sub_FFF0D598) [Code_Near_Call]
;   <- 0xFFF3F982 (sub_FFF0D498) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF0D444:
  ; XREF IN: 0xFFF0D40E(Code_Near_Call), 0xFFF0D5EA(Code_Near_Call), 0xFFF3F982(Code_Near_Call)
  FFF0D444  6080              sub     #8, sp
  FFF0D446  6604              mov.l   #0, r4
  FFF0D448  734151C901        add     #1C951h, r4, r1
  FFF0D44D  EF02              mov.l   sp, r2
  FFF0D44F  4341              sub     r4, r1
  FFF0D451  6613              mov.l   #1, r3
  FFF0D453  055BA100          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0D457  5805              movu.b  8+var_8[sp], r5
  FFF0D459  6105              cmp     #0, r5
  FFF0D45B  2120              bne.b   loc_FFF0D47B  ; XREF OUT: 0xFFF0D47B:loc_FFF0D47B
  FFF0D45D  6605              mov.l   #0, r5
  FFF0D45F  735134CB01        add     #1CB34h, r5, r1
  FFF0D464  710204            add     #8+var_4, sp, r2
  FFF0D467  4351              sub     r5, r1
  FFF0D469  6613              mov.l   #1, r3
  FFF0D46B  0543A100          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0D46F  B105              movu.b  8+var_4[sp], r5
  FFF0D471  6865              shlr    #6, r5
  FFF0D473  5B55              movu.b  r5, r5
  FFF0D475  6125              cmp     #2, r5
  FFF0D477  1C                bne.s   loc_FFF0D47B  ; XREF OUT: 0xFFF0D47B:loc_FFF0D47B
  FFF0D478  F80401            mov.b   #1, 8+var_8[sp]
loc_FFF0D47B:
  ; XREF IN: 0xFFF0D45B(Code_Near_Jump), 0xFFF0D477(Code_Near_Jump)
  FFF0D47B  5801              movu.b  8+var_8[sp], r1
  FFF0D47D  6702              rtsd    #2
