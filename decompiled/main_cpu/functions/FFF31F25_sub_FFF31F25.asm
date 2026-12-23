; ============================================================================
; Function: sub_FFF31F25
; Address:  0xFFF31F25 - 0xFFF31FD3 (size=174 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2F45B (sub_FFF2F3DC) [Code_Near_Call]
;   <- 0xFFF31B7E (sub_FFF31B1B) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EB23: ' --:--'
; ============================================================================

sub_FFF31F25:
  ; XREF IN: 0xFFF2F45B(Code_Near_Call), 0xFFF31B7E(Code_Near_Call)
  FFF31F25  6E69              pushm   r6-r9
  FFF31F27  6040              sub     #4, sp
  FFF31F29  EC35              mov.l   [r3], r5
  FFF31F2B  5B29              movu.b  r2, r9
  FFF31F2D  DC56              mov.w   [r5], r6
  FFF31F2F  EF93              mov.l   r9, r3
  FFF31F31  754220            mov.l   #20h, r2 ; ' '
  FFF31F34  EF18              mov.l   r1, r8
  FFF31F36  7F88              sstr.b
  FFF31F38  7606FF7F          cmp     #7FFFh, r6
  FFF31F3C  2126              bne.b   loc_FFF31F62  ; XREF OUT: 0xFFF31F62:loc_FFF31F62
  FFF31F3E  FB2223EBF9FF      mov.l   #asc_FFF9EB23, r2; " --:--"  ; XREF OUT: 0xFFF9EB23:asc_FFF9EB23
  FFF31F44  6663              mov.l   #6, r3
  FFF31F46  EF81              mov.l   r8, r1
  FFF31F48  7F8F              smovf
  FFF31F4A  EF81              mov.l   r8, r1
  FFF31F4C  EF92              mov.l   r9, r2
  FFF31F4E  051C94FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF31F52  EF12              mov.l   r1, r2
  FFF31F54  754414            mov.l   #14h, r4
  FFF31F57  75432D            mov.l   #2Dh, r3 ; '-'
  FFF31F5A  EF81              mov.l   r8, r1
  FFF31F5C  05F760FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF31F60  2E5B              bra.b   loc_FFF31FBB  ; XREF OUT: 0xFFF31FBB:loc_FFF31FBB
loc_FFF31F62:
  ; XREF IN: 0xFFF31F3C(Code_Near_Jump)
  FFF31F62  6106              cmp     #0, r6
  FFF31F64  1E                bne.s   loc_FFF31F6A  ; XREF OUT: 0xFFF31F6A:loc_FFF31F6A
  FFF31F65  F88412            mov.b   #12h, [r8]
  FFF31F68  2E0F              bra.b   loc_FFF31F77  ; XREF OUT: 0xFFF31F77:loc_FFF31F77
loc_FFF31F6A:
  ; XREF IN: 0xFFF31F64(Code_Near_Jump)
  FFF31F6A  6106              cmp     #0, r6
  FFF31F6C  2B06              ble.b   loc_FFF31F72  ; XREF OUT: 0xFFF31F72:loc_FFF31F72
  FFF31F6E  F8842B            mov.b   #2Bh, [r8] ; '+'
  FFF31F71  0E                bra.s   loc_FFF31F77  ; XREF OUT: 0xFFF31F77:loc_FFF31F77
loc_FFF31F72:
  ; XREF IN: 0xFFF31F6C(Code_Near_Jump)
  FFF31F72  F88414            mov.b   #14h, [r8]
  FFF31F75  7E16              neg     r6
loc_FFF31F77:
  ; XREF IN: 0xFFF31F68(Code_Near_Jump), 0xFFF31F71(Code_Near_Jump)
  FFF31F77  EF67              mov.l   r6, r7
  FFF31F79  6357              mul     #5, r7
  FFF31F7B  DF77              mov.w   r7, r7
  FFF31F7D  EF71              mov.l   r7, r1
  FFF31F7F  FD74813C          div     #3Ch, r1 ; '<'
  FFF31F83  5B11              movu.b  r1, r1
  FFF31F85  05448AFE          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF31F89  EF75              mov.l   r7, r5
  FFF31F8B  FD74853C          div     #3Ch, r5 ; '<'
  FFF31F8F  75153C            mul     #3Ch, r5 ; '<'
  FFF31F92  4357              sub     r5, r7
  FFF31F94  C301              mov.b   r1, 4+var_4[sp]
  FFF31F96  5B71              movu.b  r7, r1
  FFF31F98  05318AFE          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF31F9C  8009              mov.b   r1, 4+var_3[sp]
  FFF31F9E  6040              sub     #4, sp
  FFF31FA0  3C0206            mov.b   #6, 8+var_6[sp]
  FFF31FA3  F8090102          mov.w   #201h, 8+var_8[sp]
  FFF31FA7  718201            add     #1, r8, r2
  FFF31FAA  710104            add     #8+var_4, sp, r1
  FFF31FAD  6624              mov.l   #2, r4
  FFF31FAF  6613              mov.l   #1, r3
  FFF31FB1  059330FF          bsr.a   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF31FB5  6240              add     #4, sp
  FFF31FB7  F984033A          mov.b   #3Ah, 3[r8] ; ':'
loc_FFF31FBB:
  ; XREF IN: 0xFFF31F60(Code_Near_Jump)
  FFF31FBB  EF81              mov.l   r8, r1
  FFF31FBD  EF92              mov.l   r9, r2
  FFF31FBF  05AB93FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF31FC3  EF12              mov.l   r1, r2
  FFF31FC5  6644              mov.l   #4, r4
  FFF31FC7  754320            mov.l   #20h, r3 ; ' '
  FFF31FCA  EF81              mov.l   r8, r1
  FFF31FCC  058760FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF31FD0  3F6905            rtsd    #14h, r6-r9
