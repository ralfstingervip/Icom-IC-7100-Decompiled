; ============================================================================
; Function: sub_FFF71441
; Address:  0xFFF71441 - 0xFFF71491 (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7197D (sub_FFF718BC) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7057E (sub_FFF7057E) [Code_Near_Call]
;   -> 0xFFF706E6 (sub_FFF706E6) [Code_Near_Call]
;   -> 0xFFF71609 (sub_FFF71609) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71441:
  ; XREF IN: 0xFFF7197D(Code_Near_Call)
  FFF71441  6E67              pushm   r6-r7
  FFF71443  6040              sub     #4, sp
  FFF71445  EF17              mov.l   r1, r7
  FFF71447  F809FCFF          mov.w   #-4, 4+var_4[sp]
  FFF7144B  EF02              mov.l   sp, r2
  FFF7144D  6621              mov.l   #2, r1
  FFF7144F  052FF1FF          bsr.a   sub_FFF7057E  ; XREF OUT: 0xFFF7057E:sub_FFF7057E
  FFF71453  711600            add     #0, r1, r6
  FFF71456  280A              bge.b   loc_FFF71460  ; XREF OUT: 0xFFF71460:loc_FFF71460
  FFF71458  FB1200A143C0      mov.l   #-3FBC5F00h, r1
  FFF7145E  2E2A              bra.b   loc_FFF71488  ; XREF OUT: 0xFFF71488:loc_FFF71488
loc_FFF71460:
  ; XREF IN: 0xFFF71456(Code_Near_Jump)
  FFF71460  EF71              mov.l   r7, r1
  FFF71462  0584F2FF          bsr.a   sub_FFF706E6  ; XREF OUT: 0xFFF706E6:sub_FFF706E6
  FFF71466  711600            add     #0, r1, r6
  FFF71469  280A              bge.b   loc_FFF71473  ; XREF OUT: 0xFFF71473:loc_FFF71473
  FFF7146B  FB1200A943C0      mov.l   #-3FBC5700h, r1
  FFF71471  2E17              bra.b   loc_FFF71488  ; XREF OUT: 0xFFF71488:loc_FFF71488
loc_FFF71473:
  ; XREF IN: 0xFFF71469(Code_Near_Jump)
  FFF71473  399601            bsr.w   sub_FFF71609  ; XREF OUT: 0xFFF71609:sub_FFF71609
  FFF71476  EF16              mov.l   r1, r6
  FFF71478  6101              cmp     #0, r1
  FFF7147A  2809              bge.b   loc_FFF71483  ; XREF OUT: 0xFFF71483:loc_FFF71483
  FFF7147C  FB1200B143C0      mov.l   #-3FBC4F00h, r1
  FFF71482  0E                bra.s   loc_FFF71488  ; XREF OUT: 0xFFF71488:loc_FFF71488
loc_FFF71483:
  ; XREF IN: 0xFFF7147A(Code_Near_Jump)
  FFF71483  6601              mov.l   #0, r1
  FFF71485  3F6703            rtsd    #0Ch, r6-r7
loc_FFF71488:
  ; XREF IN: 0xFFF7145E(Code_Near_Jump), 0xFFF71471(Code_Near_Jump), 0xFFF71482(Code_Near_Jump)
  FFF71488  05BDEDFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF7148C  EF61              mov.l   r6, r1
  FFF7148E  3F6703            rtsd    #0Ch, r6-r7
