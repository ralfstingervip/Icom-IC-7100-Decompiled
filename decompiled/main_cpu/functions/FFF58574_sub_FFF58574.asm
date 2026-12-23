; ============================================================================
; Function: sub_FFF58574
; Address:  0xFFF58574 - 0xFFF585BA (size=90 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF4FCF5 (sub_FFF4FE07) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57C99 (sub_FFF57C99) [Code_Near_Call]
;   -> 0xFFF57CB4 (sub_FFF584E1) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF58574..0xFFF585BA ---
sub_FFF58574:
  ; XREF IN: 0xFFF4FCF5(Code_Near_Call)
  FFF58574  7EA6              push.l  r6
  FFF58576  3923F7            bsr.w   sub_FFF57C99  ; XREF OUT: 0xFFF57C99:sub_FFF57C99
  FFF58579  F8140C            mov.b   #0Ch, [r1]
  FFF5857C  C5010804          mov.b   arg_0[sp], 4[r1]
  FFF58580  EF16              mov.l   r1, r6
  FFF58582  6251              add     #5, r1
  FFF58584  FB22A6340000      mov.l   #byte_34A6, r2  ; XREF OUT: 0x000034A6:byte_34A6
  FFF5858A  6683              mov.l   #8, r3
  FFF5858C  7F8F              smovf
  FFF5858E  71610D            add     #0Dh, r6, r1
  FFF58591  FB22C2340000      mov.l   #byte_34C2, r2  ; XREF OUT: 0x000034C2:byte_34C2
  FFF58597  6683              mov.l   #8, r3
  FFF58599  7F8F              smovf
  FFF5859B  716115            add     #15h, r6, r1
  FFF5859E  FB22B2340000      mov.l   #byte_34B2, r2  ; XREF OUT: 0x000034B2:byte_34B2
  FFF585A4  6683              mov.l   #8, r3
  FFF585A6  7F8F              smovf
  FFF585A8  71611D            add     #1Dh, r6, r1
  FFF585AB  FB22BA340000      mov.l   #byte_34BA, r2  ; XREF OUT: 0x000034BA:byte_34BA
  FFF585B1  6683              mov.l   #8, r3
  FFF585B3  7F8F              smovf
  FFF585B5  7EB6              pop     r6
  FFF585B7  38FDF6            bra.w   loc_FFF57CB4  ; XREF OUT: 0xFFF57CB4:loc_FFF57CB4
; --- Chunk 0xFFF57CB4..0xFFF57CC8 ---
loc_FFF57CB4:
  ; XREF IN: 0xFFF582C8(Code_Near_Jump), 0xFFF58325(Code_Near_Jump), 0xFFF5837E(Code_Near_Jump), 0xFFF58427(Code_Near_Jump), 0xFFF584DE(Code_Near_Jump), 0xFFF58508(Code_Near_Jump), 0xFFF58556(Code_Near_Jump), 0xFFF58571(Code_Near_Jump), ... (+2)
  FFF57CB4  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CBA  5851              movu.b  [r5], r1
  FFF57CBC  39D2FF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57CBF  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CC5  C351              mov.b   r1, [r5]
  FFF57CC7  02                rts
