; ============================================================================
; Function: sub_FFF2DBDA
; Address:  0xFFF2DBDA - 0xFFF2DC36 (size=92 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2D646 (sub_FFF2D617) [Code_Near_Call]
;   <- 0xFFF2D6A2 (sub_FFF2D68E) [Code_Near_Call]
;   <- 0xFFF2DE17 (sub_FFF2DE06) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1AA5B (sub_FFF1AA5B) [Code_Near_Call]
;   -> 0xFFF1A995 (sub_FFF1A995) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1AA71 (sub_FFF1AA71) [Code_Near_Call]
; ============================================================================

sub_FFF2DBDA:
  ; XREF IN: 0xFFF2D646(Code_Near_Call), 0xFFF2D6A2(Code_Near_Call), 0xFFF2DE17(Code_Near_Call)
  FFF2DBDA  6E67              pushm   r6-r7
  FFF2DBDC  60C0              sub     #0Ch, sp
  FFF2DBDE  5B33              movu.b  r3, r3
  FFF2DBE0  EF26              mov.l   r2, r6
  FFF2DBE2  EF17              mov.l   r1, r7
  FFF2DBE4  6103              cmp     #0, r3
  FFF2DBE6  202A              beq.b   loc_FFF2DC10  ; XREF OUT: 0xFFF2DC10:loc_FFF2DC10
  FFF2DBE8  710104            add     #0Ch+var_8, sp, r1
  FFF2DBEB  6653              mov.l   #5, r3
  FFF2DBED  EF62              mov.l   r6, r2
  FFF2DBEF  7F8F              smovf
  FFF2DBF1  3C0900            mov.b   #0, 0Ch+var_3[sp]
  FFF2DBF4  F80400            mov.b   #0, 0Ch+var_C[sp]
  FFF2DBF7  710204            add     #0Ch+var_8, sp, r2
  FFF2DBFA  710101            add     #0Ch+var_B, sp, r1
  FFF2DBFD  6633              mov.l   #3, r3
  FFF2DBFF  055CCEFE          bsr.a   sub_FFF1AA5B  ; XREF OUT: 0xFFF1AA5B:sub_FFF1AA5B
  FFF2DC03  EF01              mov.l   sp, r1
  FFF2DC05  0590CDFE          bsr.a   sub_FFF1A995  ; XREF OUT: 0xFFF1A995:sub_FFF1A995
  FFF2DC09  63A1              mul     #0Ah, r1
  FFF2DC0B  E371              mov.l   r1, [r7]
  FFF2DC0D  3F6705            rtsd    #14h, r6-r7
loc_FFF2DC10:
  ; XREF IN: 0xFFF2DBE6(Code_Near_Jump)
  FFF2DC10  EC72              mov.l   [r7], r2
  FFF2DC12  EF01              mov.l   sp, r1
  FFF2DC14  FD74920A          divu    #0Ah, r2
  FFF2DC18  6643              mov.l   #4, r3
  FFF2DC1A  05F0CDFE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF2DC1E  710201            add     #0Ch+var_B, sp, r2
  FFF2DC21  710104            add     #0Ch+var_8, sp, r1
  FFF2DC24  6633              mov.l   #3, r3
  FFF2DC26  054BCEFE          bsr.a   sub_FFF1AA71  ; XREF OUT: 0xFFF1AA71:sub_FFF1AA71
  FFF2DC2A  710204            add     #0Ch+var_8, sp, r2
  FFF2DC2D  6653              mov.l   #5, r3
  FFF2DC2F  EF61              mov.l   r6, r1
  FFF2DC31  7F8F              smovf
  FFF2DC33  3F6705            rtsd    #14h, r6-r7
