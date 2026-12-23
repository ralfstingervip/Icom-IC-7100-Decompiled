; ============================================================================
; Function: sub_FFF6C0D4
; Address:  0xFFF6C0D4 - 0xFFF6C14A (size=118 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6C7A4 (sub_FFF6C663) [Code_Near_Call]
;   <- 0xFFF6C8CD (sub_FFF6C83B) [Code_Near_Call]
;   <- 0xFFF6C974 (sub_FFF6C83B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4A8FB (sub_FFF4A8FB) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF6C0D4:
  ; XREF IN: 0xFFF6C7A4(Code_Near_Call), 0xFFF6C8CD(Code_Near_Call), 0xFFF6C974(Code_Near_Call)
  FFF6C0D4  6E6A              pushm   r6-r10
  FFF6C0D6  60C0              sub     #0Ch, sp
  FFF6C0D8  EF19              mov.l   r1, r9
  FFF6C0DA  EF3A              mov.l   r3, r10
  FFF6C0DC  6608              mov.l   #0, r8
  FFF6C0DE  7402FFFFFF7F      cmp     #7FFFFFFFh, r2
  FFF6C0E4  2061              beq.b   loc_FFF6C145  ; XREF OUT: 0xFFF6C145:loc_FFF6C145
  FFF6C0E6  6102              cmp     #0, r2
  FFF6C0E8  280C              bge.b   loc_FFF6C0F4  ; XREF OUT: 0xFFF6C0F4:loc_FFF6C0F4
  FFF6C0EA  75452D            mov.l   #2Dh, r5 ; '-'
  FFF6C0ED  FD2095            mov.b   r5, [r9+]
  FFF6C0F0  6618              mov.l   #1, r8
  FFF6C0F2  7E12              neg     r2
loc_FFF6C0F4:
  ; XREF IN: 0xFFF6C0E8(Code_Near_Jump)
  FFF6C0F4  EF21              mov.l   r2, r1
  FFF6C0F6  0505E8FD          bsr.a   sub_FFF4A8FB  ; XREF OUT: 0xFFF4A8FB:sub_FFF4A8FB
  FFF6C0FA  EF12              mov.l   r1, r2
  FFF6C0FC  EF01              mov.l   sp, r1
  FFF6C0FE  6643              mov.l   #4, r3
  FFF6C100  050AE9FA          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF6C104  EF02              mov.l   sp, r2
  FFF6C106  710104            add     #0Ch+var_8, sp, r1
  FFF6C109  6643              mov.l   #4, r3
  FFF6C10B  05C7EBFA          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF6C10F  710204            add     #0Ch+var_8, sp, r2
  FFF6C112  EF24              mov.l   r2, r4
  FFF6C114  6607              mov.l   #0, r7
loc_FFF6C116:
  ; XREF IN: 0xFFF6C125(Code_Near_Jump)
  FFF6C116  5845              movu.b  [r4], r5
  FFF6C118  755530            cmp     #30h, r5 ; '0'
  FFF6C11B  210C              bne.b   loc_FFF6C127  ; XREF OUT: 0xFFF6C127:loc_FFF6C127
  FFF6C11D  6217              add     #1, r7
  FFF6C11F  5B77              movu.b  r7, r7
  FFF6C121  6214              add     #1, r4
  FFF6C123  6167              cmp     #6, r7
  FFF6C125  29F1              blt.b   loc_FFF6C116  ; XREF OUT: 0xFFF6C116:loc_FFF6C116
loc_FFF6C127:
  ; XREF IN: 0xFFF6C11B(Code_Near_Jump)
  FFF6C127  6676              mov.l   #7, r6
  FFF6C129  4376              sub     r7, r6
  FFF6C12B  4B72              add     r7, r2
  FFF6C12D  EF63              mov.l   r6, r3
  FFF6C12F  EF91              mov.l   r9, r1
  FFF6C131  7F8F              smovf
  FFF6C133  5B65              movu.b  r6, r5
  FFF6C135  4B59              add     r5, r9
  FFF6C137  6674              mov.l   #7, r4
  FFF6C139  C39A              mov.b   r10, [r9]
  FFF6C13B  4374              sub     r7, r4
  FFF6C13D  C5090B01          mov.b   0Ch+var_1[sp], 1[r9]
  FFF6C141  4B48              add     r4, r8
  FFF6C143  6228              add     #2, r8
loc_FFF6C145:
  ; XREF IN: 0xFFF6C0E4(Code_Near_Jump)
  FFF6C145  5B81              movu.b  r8, r1
  FFF6C147  3F6A08            rtsd    #20h, r6-r10
