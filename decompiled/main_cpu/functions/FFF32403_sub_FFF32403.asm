; ============================================================================
; Function: sub_FFF32403
; Address:  0xFFF32403 - 0xFFF32491 (size=142 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF324C0 (sub_FFF32491) [Code_Near_Call]
;   <- 0xFFF32514 (sub_FFF324C6) [Code_Near_Call]
;   <- 0xFFF32589 (sub_FFF32554) [Code_Near_Call]
;   <- 0xFFF55A0C (sub_FFF559E7) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF32403:
  ; XREF IN: 0xFFF324C0(Code_Near_Call), 0xFFF32514(Code_Near_Call), 0xFFF32589(Code_Near_Call), 0xFFF55A0C(Code_Near_Call)
  FFF32403  6E6A              pushm   r6-r10
  FFF32405  6080              sub     #8, sp
  FFF32407  B135              movu.b  4[r3], r5
  FFF32409  EF36              mov.l   r3, r6
  FFF3240B  EF18              mov.l   r1, r8
  FFF3240D  5B2A              movu.b  r2, r10
  FFF3240F  EF49              mov.l   r4, r9
  FFF32411  6657              mov.l   #5, r7
  FFF32413  755599            cmp     #-67h, r5
  FFF32416  211B              bne.b   loc_FFF32431  ; XREF OUT: 0xFFF32431:loc_FFF32431
  FFF32418  B16D              movu.b  5[r6], r5
  FFF3241A  755599            cmp     #-67h, r5
  FFF3241D  2114              bne.b   loc_FFF32431  ; XREF OUT: 0xFFF32431:loc_FFF32431
  FFF3241F  B1E5              movu.b  6[r6], r5
  FFF32421  755599            cmp     #-67h, r5
  FFF32424  210D              bne.b   loc_FFF32431  ; XREF OUT: 0xFFF32431:loc_FFF32431
  FFF32426  EF01              mov.l   sp, r1
  FFF32428  6683              mov.l   #8, r3
  FFF3242A  754214            mov.l   #14h, r2
  FFF3242D  7F88              sstr.b
  FFF3242F  2E2C              bra.b   loc_FFF3245B  ; XREF OUT: 0xFFF3245B:loc_FFF3245B
loc_FFF32431:
  ; XREF IN: 0xFFF32416(Code_Near_Jump), 0xFFF3241D(Code_Near_Jump), 0xFFF32424(Code_Near_Jump)
  FFF32431  6040              sub     #4, sp
  FFF32433  3C0206            mov.b   #6, 0Ch+var_A[sp]
  FFF32436  F8090102          mov.w   #201h, 0Ch+var_C[sp]
  FFF3243A  710204            add     #0Ch+var_8, sp, r2
  FFF3243D  716104            add     #4, r6, r1
  FFF32440  6624              mov.l   #2, r4
  FFF32442  6613              mov.l   #1, r3
  FFF32444  05002CFF          bsr.a   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF32448  F80506            mov.w   #6, 0Ch+var_C[sp]
  FFF3244B  71020A            add     #0Ch+var_2, sp, r2
  FFF3244E  716106            add     #6, r6, r1
  FFF32451  6624              mov.l   #2, r4
  FFF32453  6613              mov.l   #1, r3
  FFF32455  05292CFF          bsr.a   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF32459  6240              add     #4, sp
loc_FFF3245B:
  ; XREF IN: 0xFFF3242F(Code_Near_Jump)
  FFF3245B  5B99              movu.b  r9, r9
  FFF3245D  3C023A            mov.b   #3Ah, 8+var_6[sp] ; ':'
  FFF32460  6109              cmp     #0, r9
  FFF32462  16                beq.s   loc_FFF32468  ; XREF OUT: 0xFFF32468:loc_FFF32468
  FFF32463  3C053A            mov.b   #3Ah, 8+var_3[sp] ; ':'
  FFF32466  6687              mov.l   #8, r7
loc_FFF32468:
  ; XREF IN: 0xFFF32462(Code_Near_Jump)
  FFF32468  EFA3              mov.l   r10, r3
  FFF3246A  EF81              mov.l   r8, r1
  FFF3246C  754220            mov.l   #20h, r2 ; ' '
  FFF3246F  7F88              sstr.b
  FFF32471  EF02              mov.l   sp, r2
  FFF32473  EF73              mov.l   r7, r3
  FFF32475  EF81              mov.l   r8, r1
  FFF32477  7F8F              smovf
  FFF32479  EF81              mov.l   r8, r1
  FFF3247B  EFA2              mov.l   r10, r2
  FFF3247D  05ED8EFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF32481  EF12              mov.l   r1, r2
  FFF32483  6644              mov.l   #4, r4
  FFF32485  754320            mov.l   #20h, r3 ; ' '
  FFF32488  EF81              mov.l   r8, r1
  FFF3248A  05C95BFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF3248E  3F6A07            rtsd    #1Ch, r6-r10
