; ============================================================================
; Function: sub_FFF075B0
; Address:  0xFFF075B0 - 0xFFF075FF (size=79 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF08ABC (sub_FFF08AAF) [Code_Near_Call]
;   <- 0xFFF0A7BB (sub_FFF0A7B1) [Code_Near_Call]
;   <- 0xFFF0B1F5 (sub_FFF0B1DC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF06B8E (sub_FFF06B8E) [Code_Near_Call]
; ============================================================================

sub_FFF075B0:
  ; XREF IN: 0xFFF08ABC(Code_Near_Call), 0xFFF0A7BB(Code_Near_Call), 0xFFF0B1F5(Code_Near_Call)
  FFF075B0  6E68              pushm   r6-r8
  FFF075B2  6040              sub     #4, sp
  FFF075B4  F80401            mov.b   #1, 4+var_4[sp]
  FFF075B7  6622              mov.l   #2, r2
  FFF075B9  EF17              mov.l   r1, r7
  FFF075BB  EFF8              mov.l   r15, r8
  FFF075BD  05163501          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF075C1  6101              cmp     #0, r1
  FFF075C3  2031              beq.b   loc_FFF075F4  ; XREF OUT: 0xFFF075F4:loc_FFF075F4
  FFF075C5  FD3871            movu.b  [r7+], r1
  FFF075C8  05903301          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF075CC  6111              cmp     #1, r1
  FFF075CE  2926              blt.b   loc_FFF075F4  ; XREF OUT: 0xFFF075F4:loc_FFF075F4
  FFF075D0  61D1              cmp     #0Dh, r1
  FFF075D2  2A22              bgt.b   loc_FFF075F4  ; XREF OUT: 0xFFF075F4:loc_FFF075F4
  FFF075D4  7116FF            add     #-1, r1, r6
  FFF075D7  5B61              movu.b  r6, r1
  FFF075D9  05B5F5FF          bsr.a   sub_FFF06B8E  ; XREF OUT: 0xFFF06B8E:sub_FFF06B8E
  FFF075DD  6101              cmp     #0, r1
  FFF075DF  2115              bne.b   loc_FFF075F4  ; XREF OUT: 0xFFF075F4:loc_FFF075F4
  FFF075E1  800E              mov.b   r6, 4+var_3[sp]
  FFF075E3  5876              movu.b  [r7], r6
  FFF075E5  6116              cmp     #1, r6
  FFF075E7  290D              blt.b   loc_FFF075F4  ; XREF OUT: 0xFFF075F4:loc_FFF075F4
  FFF075E9  6136              cmp     #3, r6
  FFF075EB  2A09              bgt.b   loc_FFF075F4  ; XREF OUT: 0xFFF075F4:loc_FFF075F4
  FFF075ED  6016              sub     #1, r6
  FFF075EF  8086              mov.b   r6, 4+var_2[sp]
  FFF075F1  F80400            mov.b   #0, 4+var_4[sp]
loc_FFF075F4:
  ; XREF IN: 0xFFF075C3(Code_Near_Jump), 0xFFF075CE(Code_Near_Jump), 0xFFF075D2(Code_Near_Jump), 0xFFF075DF(Code_Near_Jump), 0xFFF075E7(Code_Near_Jump), 0xFFF075EB(Code_Near_Jump)
  FFF075F4  EF02              mov.l   sp, r2
  FFF075F6  EF81              mov.l   r8, r1
  FFF075F8  6633              mov.l   #3, r3
  FFF075FA  7F8F              smovf
  FFF075FC  3F6804            rtsd    #10h, r6-r8
