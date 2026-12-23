; ============================================================================
; Function: sub_FFF7BC64
; Address:  0xFFF7BC64 - 0xFFF7BCA1 (size=61 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF5B1E7 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B234 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B281 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B2CE (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5C83E (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C894 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C918 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C95D (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C990 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C9B1 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF7B409 (sub_FFF7B389) [Code_Near_Call]
;   <- 0xFFF7B569 (sub_FFF7B4D3) [Code_Near_Call]
; ============================================================================

sub_FFF7BC64:
  ; XREF IN: 0xFFF5B1E7(Code_Near_Call), 0xFFF5B234(Code_Near_Call), 0xFFF5B281(Code_Near_Call), 0xFFF5B2CE(Code_Near_Call), 0xFFF5C83E(Code_Near_Call), 0xFFF5C894(Code_Near_Call), 0xFFF5C918(Code_Near_Call), 0xFFF5C95D(Code_Near_Call), ... (+4)
  FFF7BC64  6101              cmp     #0, r1
  FFF7BC66  2038              beq.b   loc_FFF7BC9E  ; XREF OUT: 0xFFF7BC9E:loc_FFF7BC9E
  FFF7BC68  6101              cmp     #0, r1
  FFF7BC6A  FCDB47            scn.l   r4
  FFF7BC6D  2604              bpz.b   loc_FFF7BC71  ; XREF OUT: 0xFFF7BC71:loc_FFF7BC71
  FFF7BC6F  7E11              neg     r1
loc_FFF7BC71:
  ; XREF IN: 0xFFF7BC6D(Code_Near_Jump)
  FFF7BC71  FB3A1F04          mov.l   #41Fh, r3
loc_FFF7BC75:
  ; XREF IN: 0xFFF7BC8D(Code_Near_Jump)
  FFF7BC75  6013              sub     #1, r3
  FFF7BC77  6C11              shll    #1, r1
  FFF7BC79  2216              bgeu.b  loc_FFF7BC8F  ; XREF OUT: 0xFFF7BC8F:loc_FFF7BC8F
  FFF7BC7B  6013              sub     #1, r3
  FFF7BC7D  6C11              shll    #1, r1
  FFF7BC7F  2210              bgeu.b  loc_FFF7BC8F  ; XREF OUT: 0xFFF7BC8F:loc_FFF7BC8F
  FFF7BC81  6013              sub     #1, r3
  FFF7BC83  6C11              shll    #1, r1
  FFF7BC85  220A              bgeu.b  loc_FFF7BC8F  ; XREF OUT: 0xFFF7BC8F:loc_FFF7BC8F
  FFF7BC87  6013              sub     #1, r3
  FFF7BC89  6C11              shll    #1, r1
  FFF7BC8B  2204              bgeu.b  loc_FFF7BC8F  ; XREF OUT: 0xFFF7BC8F:loc_FFF7BC8F
  FFF7BC8D  2EE8              bra.b   loc_FFF7BC75  ; XREF OUT: 0xFFF7BC75:loc_FFF7BC75
loc_FFF7BC8F:
  ; XREF IN: 0xFFF7BC79(Code_Near_Jump), 0xFFF7BC7F(Code_Near_Jump), 0xFFF7BC85(Code_Near_Jump), 0xFFF7BC8B(Code_Near_Jump)
  FFF7BC8F  EF12              mov.l   r1, r2
  FFF7BC91  6D41              shll    #14h, r1
  FFF7BC93  68C2              shlr    #0Ch, r2
  FFF7BC95  6D43              shll    #14h, r3
  FFF7BC97  5732              or      r3, r2
  FFF7BC99  6DF4              shll    #1Fh, r4
  FFF7BC9B  5742              or      r4, r2
  FFF7BC9D  02                rts
loc_FFF7BC9E:
  ; XREF IN: 0xFFF7BC66(Code_Near_Jump)
  FFF7BC9E  6602              mov.l   #0, r2
  FFF7BCA0  02                rts
