; ============================================================================
; Function: sub_FFF4C36D
; Address:  0xFFF4C36D - 0xFFF4C401 (size=148 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4C081 (sub_FFF37ACF) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9CD45: 'CQCQCQ  '
;   0xFFF9CD0C: '                    @'
; ============================================================================

sub_FFF4C36D:
  ; XREF IN: 0xFFF4C081(Code_Near_Call)
  FFF4C36D  6E68              pushm   r6-r8
  FFF4C36F  6080              sub     #8, sp
  FFF4C371  EF26              mov.l   r2, r6
  FFF4C373  5B18              movu.b  r1, r8
  FFF4C375  05BF25FF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4C379  5B66              movu.b  r6, r6
  FFF4C37B  6617              mov.l   #1, r7
  FFF4C37D  059526FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4C381  6106              cmp     #0, r6
  FFF4C383  200C              beq.b   loc_FFF4C38F  ; XREF OUT: 0xFFF4C38F:loc_FFF4C38F
  FFF4C385  6116              cmp     #1, r6
  FFF4C387  2045              beq.b   loc_FFF4C3CC  ; XREF OUT: 0xFFF4C3CC:loc_FFF4C3CC
  FFF4C389  6126              cmp     #2, r6
  FFF4C38B  2048              beq.b   loc_FFF4C3D3  ; XREF OUT: 0xFFF4C3D3:loc_FFF4C3D3
  FFF4C38D  2E6F              bra.b   loc_FFF4C3FC  ; XREF OUT: 0xFFF4C3FC:loc_FFF4C3FC
loc_FFF4C38F:
  ; XREF IN: 0xFFF4C383(Code_Near_Jump)
  FFF4C38F  FB22D0D50000      mov.l   #byte_D5D0, r2  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF4C395  EF01              mov.l   sp, r1
  FFF4C397  05D6B700          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4C39B  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF4C3A1  EF01              mov.l   sp, r1
  FFF4C3A3  6683              mov.l   #8, r3
  FFF4C3A5  0556F202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4C3A9  6101              cmp     #0, r1
  FFF4C3AB  2051              beq.b   loc_FFF4C3FC  ; XREF OUT: 0xFFF4C3FC:loc_FFF4C3FC
  FFF4C3AD  FB220CCDF9FF      mov.l   #unk_FFF9CD0C, r2  ; XREF OUT: 0xFFF9CD0C:unk_FFF9CD0C
  FFF4C3B3  EF01              mov.l   sp, r1
  FFF4C3B5  6683              mov.l   #8, r3
  FFF4C3B7  0544F202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4C3BB  6101              cmp     #0, r1
  FFF4C3BD  203F              beq.b   loc_FFF4C3FC  ; XREF OUT: 0xFFF4C3FC:loc_FFF4C3FC
  FFF4C3BF  5805              movu.b  8+var_8[sp], r5
  FFF4C3C1  75552F            cmp     #2Fh, r5 ; '/'
  FFF4C3C4  2033              beq.b   loc_FFF4C3F7  ; XREF OUT: 0xFFF4C3F7:loc_FFF4C3F7
  FFF4C3C6  6108              cmp     #0, r8
  FFF4C3C8  2132              bne.b   loc_FFF4C3FA  ; XREF OUT: 0xFFF4C3FA:loc_FFF4C3FA
  FFF4C3CA  2E32              bra.b   loc_FFF4C3FC  ; XREF OUT: 0xFFF4C3FC:loc_FFF4C3FC
loc_FFF4C3CC:
  ; XREF IN: 0xFFF4C387(Code_Near_Jump)
  FFF4C3CC  FB22D7D50000      mov.l   #byte_D5D7, r2  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4C3D2  0F                bra.s   loc_FFF4C3D9  ; XREF OUT: 0xFFF4C3D9:loc_FFF4C3D9
loc_FFF4C3D3:
  ; XREF IN: 0xFFF4C38B(Code_Near_Jump)
  FFF4C3D3  FB22DED50000      mov.l   #byte_D5DE, r2  ; XREF OUT: 0x0000D5DE:byte_D5DE
loc_FFF4C3D9:
  ; XREF IN: 0xFFF4C3D2(Code_Near_Jump)
  FFF4C3D9  EF01              mov.l   sp, r1
  FFF4C3DB  0592B700          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4C3DF  FB220CCDF9FF      mov.l   #unk_FFF9CD0C, r2  ; XREF OUT: 0xFFF9CD0C:unk_FFF9CD0C
  FFF4C3E5  EF01              mov.l   sp, r1
  FFF4C3E7  6683              mov.l   #8, r3
  FFF4C3E9  0512F202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4C3ED  6101              cmp     #0, r1
  FFF4C3EF  200D              beq.b   loc_FFF4C3FC  ; XREF OUT: 0xFFF4C3FC:loc_FFF4C3FC
  FFF4C3F1  B18D              movu.b  8+var_1[sp], r5
  FFF4C3F3  755547            cmp     #47h, r5 ; 'G'
  FFF4C3F6  16                beq.s   loc_FFF4C3FC  ; XREF OUT: 0xFFF4C3FC:loc_FFF4C3FC
loc_FFF4C3F7:
  ; XREF IN: 0xFFF4C3C4(Code_Near_Jump)
  FFF4C3F7  6108              cmp     #0, r8
  FFF4C3F9  1B                bne.s   loc_FFF4C3FC  ; XREF OUT: 0xFFF4C3FC:loc_FFF4C3FC
loc_FFF4C3FA:
  ; XREF IN: 0xFFF4C3C8(Code_Near_Jump)
  FFF4C3FA  6607              mov.l   #0, r7
loc_FFF4C3FC:
  ; XREF IN: 0xFFF4C38D(Code_Near_Jump), 0xFFF4C3AB(Code_Near_Jump), 0xFFF4C3BD(Code_Near_Jump), 0xFFF4C3CA(Code_Near_Jump), 0xFFF4C3EF(Code_Near_Jump), 0xFFF4C3F6(Code_Near_Jump), 0xFFF4C3F9(Code_Near_Jump)
  FFF4C3FC  EF71              mov.l   r7, r1
  FFF4C3FE  3F6805            rtsd    #14h, r6-r8
