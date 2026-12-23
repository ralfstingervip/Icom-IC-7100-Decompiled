; ============================================================================
; Function: sub_FFF5DB98
; Address:  0xFFF5DB98 - 0xFFF5DBF3 (size=91 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5DC16 (sub_FFF5DC0C) [Code_Near_Call]
;   <- 0xFFF5DC75 (sub_FFF5DC62) [Code_Near_Call]
;   <- 0xFFF5E06A (sub_FFF5E064) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
; ============================================================================

sub_FFF5DB98:
  ; XREF IN: 0xFFF5DC16(Code_Near_Call), 0xFFF5DC75(Code_Near_Call), 0xFFF5E06A(Code_Near_Call)
  FFF5DB98  7EA6              push.l  r6
  FFF5DB9A  6080              sub     #8, sp
  FFF5DB9C  EF16              mov.l   r1, r6
  FFF5DB9E  EF01              mov.l   sp, r1
  FFF5DBA0  050A8A00          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF5DBA4  5801              movu.b  8+var_8[sp], r1
  FFF5DBA6  05B2CDFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DBAA  C301              mov.b   r1, 8+var_8[sp]
  FFF5DBAC  B009              movu.b  8+var_7[sp], r1
  FFF5DBAE  05AACDFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DBB2  8009              mov.b   r1, 8+var_7[sp]
  FFF5DBB4  B081              movu.b  8+var_6[sp], r1
  FFF5DBB6  05A2CDFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DBBA  8081              mov.b   r1, 8+var_6[sp]
  FFF5DBBC  B101              movu.b  8+var_4[sp], r1
  FFF5DBBE  059ACDFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DBC2  8101              mov.b   r1, 8+var_4[sp]
  FFF5DBC4  B109              movu.b  8+var_3[sp], r1
  FFF5DBC6  0592CDFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DBCA  8109              mov.b   r1, 8+var_3[sp]
  FFF5DBCC  B181              movu.b  8+var_2[sp], r1
  FFF5DBCE  058ACDFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DBD2  8181              mov.b   r1, 8+var_2[sp]
  FFF5DBD4  C361              mov.b   r1, [r6]
  FFF5DBD6  C5060501          mov.b   8+var_3[sp], 1[r6]
  FFF5DBDA  C5060402          mov.b   8+var_4[sp], 2[r6]
  FFF5DBDE  C5060303          mov.b   8+var_5[sp], 3[r6]
  FFF5DBE2  C5060204          mov.b   8+var_6[sp], 4[r6]
  FFF5DBE6  C5060105          mov.b   8+var_7[sp], 5[r6]
  FFF5DBEA  C40606            mov.b   8+var_8[sp], 6[r6]
  FFF5DBED  3C6714            mov.b   #14h, 7[r6]
  FFF5DBF0  3F6603            rtsd    #0Ch, r6-r6
