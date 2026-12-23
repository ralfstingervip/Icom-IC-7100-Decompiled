; ============================================================================
; Function: sub_FFF26BD2
; Address:  0xFFF26BD2 - 0xFFF26C04 (size=50 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF26C74 (sub_FFF26C59) [Code_Near_Call]
;   <- 0xFFF32017 (sub_FFF31FF9) [Code_Near_Call]
;   <- 0xFFF33E80 (sub_FFF33C9F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; ============================================================================

sub_FFF26BD2:
  ; XREF IN: 0xFFF26C74(Code_Near_Call), 0xFFF32017(Code_Near_Call), 0xFFF33E80(Code_Near_Call)
  FFF26BD2  7EA6              push.l  r6
  FFF26BD4  6040              sub     #4, sp
  FFF26BD6  5B25              movu.b  r2, r5
  FFF26BD8  751564            mul     #64h, r5 ; 'd'
  FFF26BDB  FD7895FF00        divu    #0FFh, r5
  FFF26BE0  EF16              mov.l   r1, r6
  FFF26BE2  5B52              movu.b  r5, r2
  FFF26BE4  EF01              mov.l   sp, r1
  FFF26BE6  05FC3DFF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF26BEA  6040              sub     #4, sp
  FFF26BEC  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF26BF0  710104            add     #8+var_4, sp, r1
  FFF26BF3  6634              mov.l   #3, r4
  FFF26BF5  6603              mov.l   #0, r3
  FFF26BF7  EF62              mov.l   r6, r2
  FFF26BF9  3985E4            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF26BFC  6240              add     #4, sp
  FFF26BFE  3C6325            mov.b   #25h, 3[r6] ; '%'
  FFF26C01  3F6602            rtsd    #8, r6-r6
