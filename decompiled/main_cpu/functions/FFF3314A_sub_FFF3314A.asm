; ============================================================================
; Function: sub_FFF3314A
; Address:  0xFFF3314A - 0xFFF33178 (size=46 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF333B7 (sub_FFF3324E) [Code_Near_Call]
;   <- 0xFFF333C5 (sub_FFF3324E) [Code_Near_Call]
;   <- 0xFFF333D3 (sub_FFF3324E) [Code_Near_Call]
;   <- 0xFFF333DC (sub_FFF3324E) [Code_Near_Call]
;   <- 0xFFF333F4 (sub_FFF3324E) [Code_Near_Call]
;   <- 0xFFF33402 (sub_FFF3324E) [Code_Near_Call]
;   <- 0xFFF33A1B (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF33A29 (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF33A37 (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF33A40 (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF33A58 (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF33A66 (sub_FFF33682) [Code_Near_Call]
; ============================================================================

sub_FFF3314A:
  ; XREF IN: 0xFFF333B7(Code_Near_Call), 0xFFF333C5(Code_Near_Call), 0xFFF333D3(Code_Near_Call), 0xFFF333DC(Code_Near_Call), 0xFFF333F4(Code_Near_Call), 0xFFF33402(Code_Near_Call), 0xFFF33A1B(Code_Near_Call), 0xFFF33A29(Code_Near_Call), ... (+4)
  FFF3314A  5B33              movu.b  r3, r3
  FFF3314C  EF2F              mov.l   r2, r15
  FFF3314E  6602              mov.l   #0, r2
  FFF33150  4B31              add     r3, r1
  FFF33152  2E1F              bra.b   loc_FFF33171  ; XREF OUT: 0xFFF33171:loc_FFF33171
loc_FFF33154:
  ; XREF IN: 0xFFF33175(Code_Near_Jump)
  FFF33154  5BFF              movu.b  r15, r15
  FFF33156  EFF5              mov.l   r15, r5
  FFF33158  FD74850A          div     #0Ah, r5
  FFF3315C  63A5              mul     #0Ah, r5
  FFF3315E  FF045F            sub     r5, r15, r4
  FFF33161  1D                bne.s   loc_FFF33166  ; XREF OUT: 0xFFF33166:loc_FFF33166
  FFF33162  F8140F            mov.b   #0Fh, [r1]
  FFF33165  0E                bra.s   loc_FFF3316B  ; XREF OUT: 0xFFF3316B:loc_FFF3316B
loc_FFF33166:
  ; XREF IN: 0xFFF33161(Code_Near_Jump)
  FFF33166  714530            add     #30h, r4, r5 ; '0'
  FFF33169  C315              mov.b   r5, [r1]
loc_FFF3316B:
  ; XREF IN: 0xFFF33165(Code_Near_Jump)
  FFF3316B  FD748F0A          div     #0Ah, r15
  FFF3316F  6212              add     #1, r2
loc_FFF33171:
  ; XREF IN: 0xFFF33152(Code_Near_Jump)
  FFF33171  6011              sub     #1, r1
  FFF33173  4732              cmp     r3, r2
  FFF33175  29DF              blt.b   loc_FFF33154  ; XREF OUT: 0xFFF33154:loc_FFF33154
  FFF33177  02                rts
