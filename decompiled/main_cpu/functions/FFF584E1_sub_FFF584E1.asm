; ============================================================================
; Function: sub_FFF584E1
; Address:  0xFFF584E1 - 0xFFF5850B (size=62 bytes, chunks=2)
; Callers (10):
;   <- 0xFFF582C8 (sub_FFF582CB) [Code_Near_Jump]
;   <- 0xFFF58325 (sub_FFF58328) [Code_Near_Jump]
;   <- 0xFFF5837E (sub_FFF58381) [Code_Near_Jump]
;   <- 0xFFF58427 (sub_FFF58405) [Code_Near_Jump]
;   <- 0xFFF584DE (sub_FFF5901C) [Code_Near_Jump]
;   <- 0xFFF58526 (sub_FFF5850B) [Code_Near_Call]
;   <- 0xFFF58556 (sub_FFF5852C) [Code_Near_Jump]
;   <- 0xFFF58571 (sub_FFF58559) [Code_Near_Jump]
;   <- 0xFFF585B7 (sub_FFF58574) [Code_Near_Jump]
;   <- 0xFFF585DB (sub_FFF585BA) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF57C8E (sub_FFF57C8E) [Code_Near_Call]
;   -> 0xFFF57C99 (sub_FFF57C99) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF584E1..0xFFF5850B ---
sub_FFF584E1:
  ; XREF IN: 0xFFF58526(Code_Near_Call)
  FFF584E1  6E6B              pushm   r6-r11
  FFF584E3  EF2A              mov.l   r2, r10
  FFF584E5  EF19              mov.l   r1, r9
  FFF584E7  EF38              mov.l   r3, r8
  FFF584E9  EF47              mov.l   r4, r7
  FFF584EB  590B1C            movu.b  arg_0[sp], r11
  FFF584EE  39ABF7            bsr.w   sub_FFF57C99  ; XREF OUT: 0xFFF57C99:sub_FFF57C99
  FFF584F1  EF16              mov.l   r1, r6
  FFF584F3  C319              mov.b   r9, [r1]
  FFF584F5  C71804            mov.b   r8, 4[r1]
  FFF584F8  811F              mov.b   r7, 5[r1]
  FFF584FA  6261              add     #6, r1
  FFF584FC  75431F            mov.l   #1Fh, r3
  FFF584FF  EFA2              mov.l   r10, r2
  FFF58501  7F8F              smovf
  FFF58503  C76B25            mov.b   r11, 25h[r6]
  FFF58506  6F6B              popm    r6-r11
  FFF58508  38ACF7            bra.w   loc_FFF57CB4  ; XREF OUT: 0xFFF57CB4:loc_FFF57CB4
; --- Chunk 0xFFF57CB4..0xFFF57CC8 ---
loc_FFF57CB4:
  ; XREF IN: 0xFFF582C8(Code_Near_Jump), 0xFFF58325(Code_Near_Jump), 0xFFF5837E(Code_Near_Jump), 0xFFF58427(Code_Near_Jump), 0xFFF584DE(Code_Near_Jump), 0xFFF58508(Code_Near_Jump), 0xFFF58556(Code_Near_Jump), 0xFFF58571(Code_Near_Jump), ... (+2)
  FFF57CB4  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CBA  5851              movu.b  [r5], r1
  FFF57CBC  39D2FF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57CBF  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CC5  C351              mov.b   r1, [r5]
  FFF57CC7  02                rts
