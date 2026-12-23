; ============================================================================
; Function: sub_FFF58381
; Address:  0xFFF58381 - 0xFFF583B3 (size=109 bytes, chunks=3)
; Callers (3):
;   <- 0xFFF47BEF (sub_FFF47B13) [Code_Near_Call]
;   <- 0xFFF49BCC (sub_FFF499A6) [Code_Near_Call]
;   <- 0xFFF4AFA2 (sub_FFF4AF8A) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF57C99 (sub_FFF57C99) [Code_Near_Call]
;   -> 0xFFF57CB4 (sub_FFF584E1) [Code_Near_Jump]
;   -> 0xFFF57C19 (sub_FFF57C19) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF58381..0xFFF583B3 ---
sub_FFF58381:
  ; XREF IN: 0xFFF47BEF(Code_Near_Call), 0xFFF49BCC(Code_Near_Call), 0xFFF4AFA2(Code_Near_Jump)
  FFF58381  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF58387  5845              movu.b  [r4], r5
  FFF58389  6115              cmp     #1, r5
  FFF5838B  2027              beq.b   loc_FFF583B2  ; XREF OUT: 0xFFF583B2:loc_FFF583B2
  FFF5838D  FB3212F70000      mov.l   #byte_F712, r3  ; XREF OUT: 0x0000F712:byte_F712
  FFF58393  5834              movu.b  [r3], r4
  FFF58395  6124              cmp     #2, r4
  FFF58397  2A1B              bgt.b   loc_FFF583B2  ; XREF OUT: 0xFFF583B2:loc_FFF583B2
  FFF58399  6214              add     #1, r4
  FFF5839B  C334              mov.b   r4, [r3]
  FFF5839D  6611              mov.l   #1, r1
  FFF5839F  397AF8            bsr.w   sub_FFF57C19  ; XREF OUT: 0xFFF57C19:sub_FFF57C19
  FFF583A2  FB326AEA0000      mov.l   #byte_EA6A, r3  ; XREF OUT: 0x0000EA6A:byte_EA6A
  FFF583A8  FB22F4E90000      mov.l   #byte_E9F4, r2  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF583AE  6631              mov.l   #3, r1
  FFF583B0  2EAA              bra.b   loc_FFF5835A  ; XREF OUT: 0xFFF5835A:loc_FFF5835A
loc_FFF583B2:
  ; XREF IN: 0xFFF5838B(Code_Near_Jump), 0xFFF58397(Code_Near_Jump)
  FFF583B2  02                rts
; --- Chunk 0xFFF57CB4..0xFFF57CC8 ---
loc_FFF57CB4:
  ; XREF IN: 0xFFF582C8(Code_Near_Jump), 0xFFF58325(Code_Near_Jump), 0xFFF5837E(Code_Near_Jump), 0xFFF58427(Code_Near_Jump), 0xFFF584DE(Code_Near_Jump), 0xFFF58508(Code_Near_Jump), 0xFFF58556(Code_Near_Jump), 0xFFF58571(Code_Near_Jump), ... (+2)
  FFF57CB4  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CBA  5851              movu.b  [r5], r1
  FFF57CBC  39D2FF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57CBF  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CC5  C351              mov.b   r1, [r5]
  FFF57CC7  02                rts
; --- Chunk 0xFFF5835A..0xFFF58381 ---
loc_FFF5835A:
  ; XREF IN: 0xFFF583B0(Code_Near_Jump)
  FFF5835A  6E69              pushm   r6-r9
  FFF5835C  EF39              mov.l   r3, r9
  FFF5835E  EF28              mov.l   r2, r8
  FFF58360  EF17              mov.l   r1, r7
  FFF58362  3937F9            bsr.w   sub_FFF57C99  ; XREF OUT: 0xFFF57C99:sub_FFF57C99
  FFF58365  EF16              mov.l   r1, r6
  FFF58367  C317              mov.b   r7, [r1]
  FFF58369  6241              add     #4, r1
  FFF5836B  75432E            mov.l   #2Eh, r3 ; '.'
  FFF5836E  EF82              mov.l   r8, r2
  FFF58370  7F8F              smovf
  FFF58372  716132            add     #32h, r6, r1 ; '2'
  FFF58375  754342            mov.l   #42h, r3 ; 'B'
  FFF58378  EF92              mov.l   r9, r2
  FFF5837A  7F8F              smovf
  FFF5837C  6F69              popm    r6-r9
  FFF5837E  3836F9            bra.w   loc_FFF57CB4  ; XREF OUT: 0xFFF57CB4:loc_FFF57CB4
