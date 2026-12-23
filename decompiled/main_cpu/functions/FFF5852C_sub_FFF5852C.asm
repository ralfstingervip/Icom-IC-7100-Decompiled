; ============================================================================
; Function: sub_FFF5852C
; Address:  0xFFF5852C - 0xFFF58559 (size=65 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF4FD1C (sub_FFF4FE07) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57C99 (sub_FFF57C99) [Code_Near_Call]
;   -> 0xFFF57CB4 (sub_FFF584E1) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF5852C..0xFFF58559 ---
sub_FFF5852C:
  ; XREF IN: 0xFFF4FD1C(Code_Near_Call)
  FFF5852C  6E67              pushm   r6-r7
  FFF5852E  EF17              mov.l   r1, r7
  FFF58530  3969F7            bsr.w   sub_FFF57C99  ; XREF OUT: 0xFFF57C99:sub_FFF57C99
  FFF58533  EF16              mov.l   r1, r6
  FFF58535  F8140A            mov.b   #0Ah, [r1]
  FFF58538  6241              add     #4, r1
  FFF5853A  EF72              mov.l   r7, r2
  FFF5853C  6683              mov.l   #8, r3
  FFF5853E  7F8F              smovf
  FFF58540  71610C            add     #0Ch, r6, r1
  FFF58543  717208            add     #8, r7, r2
  FFF58546  6683              mov.l   #8, r3
  FFF58548  7F8F              smovf
  FFF5854A  716114            add     #14h, r6, r1
  FFF5854D  717210            add     #10h, r7, r2
  FFF58550  6683              mov.l   #8, r3
  FFF58552  7F8F              smovf
  FFF58554  6F67              popm    r6-r7
  FFF58556  385EF7            bra.w   loc_FFF57CB4  ; XREF OUT: 0xFFF57CB4:loc_FFF57CB4
; --- Chunk 0xFFF57CB4..0xFFF57CC8 ---
loc_FFF57CB4:
  ; XREF IN: 0xFFF582C8(Code_Near_Jump), 0xFFF58325(Code_Near_Jump), 0xFFF5837E(Code_Near_Jump), 0xFFF58427(Code_Near_Jump), 0xFFF584DE(Code_Near_Jump), 0xFFF58508(Code_Near_Jump), 0xFFF58556(Code_Near_Jump), 0xFFF58571(Code_Near_Jump), ... (+2)
  FFF57CB4  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CBA  5851              movu.b  [r5], r1
  FFF57CBC  39D2FF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57CBF  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CC5  C351              mov.b   r1, [r5]
  FFF57CC7  02                rts
