; ============================================================================
; Function: sub_FFF58328
; Address:  0xFFF58328 - 0xFFF5835A (size=109 bytes, chunks=3)
; Callers (1):
;   <- 0xFFF465F9 (sub_FFF4655C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF57C99 (sub_FFF57C99) [Code_Near_Call]
;   -> 0xFFF57CB4 (sub_FFF584E1) [Code_Near_Jump]
;   -> 0xFFF57C19 (sub_FFF57C19) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF58328..0xFFF5835A ---
sub_FFF58328:
  ; XREF IN: 0xFFF465F9(Code_Near_Call)
  FFF58328  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF5832E  5845              movu.b  [r4], r5
  FFF58330  6115              cmp     #1, r5
  FFF58332  2027              beq.b   loc_FFF58359  ; XREF OUT: 0xFFF58359:loc_FFF58359
  FFF58334  FB3212F70000      mov.l   #byte_F712, r3  ; XREF OUT: 0x0000F712:byte_F712
  FFF5833A  5834              movu.b  [r3], r4
  FFF5833C  6124              cmp     #2, r4
  FFF5833E  2A1B              bgt.b   loc_FFF58359  ; XREF OUT: 0xFFF58359:loc_FFF58359
  FFF58340  6214              add     #1, r4
  FFF58342  C334              mov.b   r4, [r3]
  FFF58344  6601              mov.l   #0, r1
  FFF58346  39D3F8            bsr.w   sub_FFF57C19  ; XREF OUT: 0xFFF57C19:sub_FFF57C19
  FFF58349  FB3256EA0000      mov.l   #byte_EA56, r3  ; XREF OUT: 0x0000EA56:byte_EA56
  FFF5834F  FB22F4E90000      mov.l   #byte_E9F4, r2  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF58355  6621              mov.l   #2, r1
  FFF58357  2EAA              bra.b   loc_FFF58301  ; XREF OUT: 0xFFF58301:loc_FFF58301
loc_FFF58359:
  ; XREF IN: 0xFFF58332(Code_Near_Jump), 0xFFF5833E(Code_Near_Jump)
  FFF58359  02                rts
; --- Chunk 0xFFF57CB4..0xFFF57CC8 ---
loc_FFF57CB4:
  ; XREF IN: 0xFFF582C8(Code_Near_Jump), 0xFFF58325(Code_Near_Jump), 0xFFF5837E(Code_Near_Jump), 0xFFF58427(Code_Near_Jump), 0xFFF584DE(Code_Near_Jump), 0xFFF58508(Code_Near_Jump), 0xFFF58556(Code_Near_Jump), 0xFFF58571(Code_Near_Jump), ... (+2)
  FFF57CB4  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CBA  5851              movu.b  [r5], r1
  FFF57CBC  39D2FF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57CBF  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CC5  C351              mov.b   r1, [r5]
  FFF57CC7  02                rts
; --- Chunk 0xFFF58301..0xFFF58328 ---
loc_FFF58301:
  ; XREF IN: 0xFFF58357(Code_Near_Jump)
  FFF58301  6E69              pushm   r6-r9
  FFF58303  EF39              mov.l   r3, r9
  FFF58305  EF28              mov.l   r2, r8
  FFF58307  EF17              mov.l   r1, r7
  FFF58309  3990F9            bsr.w   sub_FFF57C99  ; XREF OUT: 0xFFF57C99:sub_FFF57C99
  FFF5830C  EF16              mov.l   r1, r6
  FFF5830E  C317              mov.b   r7, [r1]
  FFF58310  6241              add     #4, r1
  FFF58312  75432E            mov.l   #2Eh, r3 ; '.'
  FFF58315  EF82              mov.l   r8, r2
  FFF58317  7F8F              smovf
  FFF58319  716132            add     #32h, r6, r1 ; '2'
  FFF5831C  754314            mov.l   #14h, r3
  FFF5831F  EF92              mov.l   r9, r2
  FFF58321  7F8F              smovf
  FFF58323  6F69              popm    r6-r9
  FFF58325  388FF9            bra.w   loc_FFF57CB4  ; XREF OUT: 0xFFF57CB4:loc_FFF57CB4
