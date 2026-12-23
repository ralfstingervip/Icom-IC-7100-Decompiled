; ============================================================================
; Function: sub_FFF076AF
; Address:  0xFFF076AF - 0xFFF076D6 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF089A4 (sub_FFF0894A) [Code_Near_Call]
; ============================================================================

sub_FFF076AF:
  ; XREF IN: 0xFFF089A4(Code_Near_Call)
  FFF076AF  6040              sub     #4, sp
  FFF076B1  5B11              movu.b  r1, r1
  FFF076B3  FD8414            shlr    #4, r1, r4
  FFF076B6  5B44              movu.b  r4, r4
  FFF076B8  F80401            mov.b   #1, 4+var_4[sp]
  FFF076BB  6114              cmp     #1, r4
  FFF076BD  2A0F              bgt.b   loc_FFF076CC  ; XREF OUT: 0xFFF076CC:loc_FFF076CC
  FFF076BF  64F1              and     #0Fh, r1
  FFF076C1  800C              mov.b   r4, 4+var_3[sp]
  FFF076C3  6111              cmp     #1, r1
  FFF076C5  2A07              bgt.b   loc_FFF076CC  ; XREF OUT: 0xFFF076CC:loc_FFF076CC
  FFF076C7  8081              mov.b   r1, 4+var_2[sp]
  FFF076C9  F80400            mov.b   #0, 4+var_4[sp]
loc_FFF076CC:
  ; XREF IN: 0xFFF076BD(Code_Near_Jump), 0xFFF076C5(Code_Near_Jump)
  FFF076CC  EF02              mov.l   sp, r2
  FFF076CE  EFF1              mov.l   r15, r1
  FFF076D0  6633              mov.l   #3, r3
  FFF076D2  7F8F              smovf
  FFF076D4  6701              rtsd    #1
