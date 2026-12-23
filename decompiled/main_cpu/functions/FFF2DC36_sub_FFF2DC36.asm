; ============================================================================
; Function: sub_FFF2DC36
; Address:  0xFFF2DC36 - 0xFFF2DC9D (size=103 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5168F (sub_FFF51680) [Code_Near_Call]
;   <- 0xFFF516C2 (sub_FFF516BA) [Code_Near_Call]
;   <- 0xFFF516DF (sub_FFF516D3) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF1AA5B (sub_FFF1AA5B) [Code_Near_Call]
;   -> 0xFFF1A995 (sub_FFF1A995) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1AA71 (sub_FFF1AA71) [Code_Near_Call]
; ============================================================================

sub_FFF2DC36:
  ; XREF IN: 0xFFF5168F(Code_Near_Call), 0xFFF516C2(Code_Near_Call), 0xFFF516DF(Code_Near_Call)
  FFF2DC36  6E67              pushm   r6-r7
  FFF2DC38  60C0              sub     #0Ch, sp
  FFF2DC3A  5B33              movu.b  r3, r3
  FFF2DC3C  EF26              mov.l   r2, r6
  FFF2DC3E  EF17              mov.l   r1, r7
  FFF2DC40  6103              cmp     #0, r3
  FFF2DC42  2036              beq.b   loc_FFF2DC78  ; XREF OUT: 0xFFF2DC78:loc_FFF2DC78
  FFF2DC44  6604              mov.l   #0, r4
  FFF2DC46  754320            mov.l   #20h, r3 ; ' '
  FFF2DC49  6662              mov.l   #6, r2
  FFF2DC4B  EF61              mov.l   r6, r1
  FFF2DC4D  0506A4FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2DC51  710105            add     #0Ch+var_7, sp, r1
  FFF2DC54  6663              mov.l   #6, r3
  FFF2DC56  EF62              mov.l   r6, r2
  FFF2DC58  7F8F              smovf
  FFF2DC5A  3C0B00            mov.b   #0, 0Ch+var_1[sp]
  FFF2DC5D  3C0400            mov.b   #0, 0Ch+var_8[sp]
  FFF2DC60  710204            add     #0Ch+var_8, sp, r2
  FFF2DC63  EF01              mov.l   sp, r1
  FFF2DC65  6643              mov.l   #4, r3
  FFF2DC67  05F4CDFE          bsr.a   sub_FFF1AA5B  ; XREF OUT: 0xFFF1AA5B:sub_FFF1AA5B
  FFF2DC6B  EF01              mov.l   sp, r1
  FFF2DC6D  0528CDFE          bsr.a   sub_FFF1A995  ; XREF OUT: 0xFFF1A995:sub_FFF1A995
  FFF2DC71  63A1              mul     #0Ah, r1
  FFF2DC73  E371              mov.l   r1, [r7]
  FFF2DC75  3F6705            rtsd    #14h, r6-r7
loc_FFF2DC78:
  ; XREF IN: 0xFFF2DC42(Code_Near_Jump)
  FFF2DC78  EC72              mov.l   [r7], r2
  FFF2DC7A  EF01              mov.l   sp, r1
  FFF2DC7C  FD74920A          divu    #0Ah, r2
  FFF2DC80  6643              mov.l   #4, r3
  FFF2DC82  0588CDFE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF2DC86  EF02              mov.l   sp, r2
  FFF2DC88  710104            add     #0Ch+var_8, sp, r1
  FFF2DC8B  6643              mov.l   #4, r3
  FFF2DC8D  05E4CDFE          bsr.a   sub_FFF1AA71  ; XREF OUT: 0xFFF1AA71:sub_FFF1AA71
  FFF2DC91  710205            add     #0Ch+var_7, sp, r2
  FFF2DC94  6663              mov.l   #6, r3
  FFF2DC96  EF61              mov.l   r6, r1
  FFF2DC98  7F8F              smovf
  FFF2DC9A  3F6705            rtsd    #14h, r6-r7
