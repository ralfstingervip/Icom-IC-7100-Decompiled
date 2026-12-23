; ============================================================================
; Function: sub_FFF620A7
; Address:  0xFFF620A7 - 0xFFF62132 (size=139 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF620A1 (sub_FFF62086) [Code_Near_Call]
;   <- 0xFFF6226A (sub_FFF62277) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4A8FB (sub_FFF4A8FB) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CE63: '******.*m         '
; ============================================================================

sub_FFF620A7:
  ; XREF IN: 0xFFF620A1(Code_Near_Call), 0xFFF6226A(Code_Near_Call)
  FFF620A7  6E67              pushm   r6-r7
  FFF620A9  60C0              sub     #0Ch, sp
  FFF620AB  EF17              mov.l   r1, r7
  FFF620AD  6606              mov.l   #0, r6
  FFF620AF  7402FFFFFF7F      cmp     #7FFFFFFFh, r2
  FFF620B5  207A              beq.b   loc_FFF6212F  ; XREF OUT: 0xFFF6212F:loc_FFF6212F
  FFF620B7  6102              cmp     #0, r2
  FFF620B9  2806              bge.b   loc_FFF620BF  ; XREF OUT: 0xFFF620BF:loc_FFF620BF
  FFF620BB  6616              mov.l   #1, r6
  FFF620BD  7E12              neg     r2
loc_FFF620BF:
  ; XREF IN: 0xFFF620B9(Code_Near_Jump)
  FFF620BF  EF21              mov.l   r2, r1
  FFF620C1  053A88FE          bsr.a   sub_FFF4A8FB  ; XREF OUT: 0xFFF4A8FB:sub_FFF4A8FB
  FFF620C5  EF12              mov.l   r1, r2
  FFF620C7  6106              cmp     #0, r6
  FFF620C9  12                beq.s   loc_FFF620D3  ; XREF OUT: 0xFFF620D3:loc_FFF620D3
  FFF620CA  77023F420F        cmp     #0F423Fh, r2
  FFF620CF  250C              bleu.b  loc_FFF620DB  ; XREF OUT: 0xFFF620DB:loc_FFF620DB
  FFF620D1  2E4F              bra.b   loc_FFF62120  ; XREF OUT: 0xFFF62120:loc_FFF62120
loc_FFF620D3:
  ; XREF IN: 0xFFF620C9(Code_Near_Jump)
  FFF620D3  74027F969800      cmp     #98967Fh, r2
  FFF620D9  2447              bgtu.b  loc_FFF62120  ; XREF OUT: 0xFFF62120:loc_FFF62120
loc_FFF620DB:
  ; XREF IN: 0xFFF620CF(Code_Near_Jump)
  FFF620DB  EF01              mov.l   sp, r1
  FFF620DD  6643              mov.l   #4, r3
  FFF620DF  052B89FB          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF620E3  EF02              mov.l   sp, r2
  FFF620E5  710104            add     #0Ch+var_8, sp, r1
  FFF620E8  6643              mov.l   #4, r3
  FFF620EA  05E88BFB          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF620EE  6604              mov.l   #0, r4
  FFF620F0  0A                bra.s   loc_FFF620FA  ; XREF OUT: 0xFFF620FA:loc_FFF620FA
loc_FFF620F1:
  ; XREF IN: 0xFFF62106(Code_Near_Jump)
  FFF620F1  6164              cmp     #6, r4
  FFF620F3  2815              bge.b   loc_FFF62108  ; XREF OUT: 0xFFF62108:loc_FFF62108
  FFF620F5  F83420            mov.b   #20h, [r3] ; ' '
  FFF620F8  6214              add     #1, r4
loc_FFF620FA:
  ; XREF IN: 0xFFF620F0(Code_Near_Jump)
  FFF620FA  710304            add     #0Ch+var_8, sp, r3
  FFF620FD  5B44              movu.b  r4, r4
  FFF620FF  4B43              add     r4, r3
  FFF62101  5835              movu.b  [r3], r5
  FFF62103  755530            cmp     #30h, r5 ; '0'
  FFF62106  20EB              beq.b   loc_FFF620F1  ; XREF OUT: 0xFFF620F1:loc_FFF620F1
loc_FFF62108:
  ; XREF IN: 0xFFF620F3(Code_Near_Jump)
  FFF62108  6106              cmp     #0, r6
  FFF6210A  16                beq.s   loc_FFF62110  ; XREF OUT: 0xFFF62110:loc_FFF62110
  FFF6210B  6013              sub     #1, r3
  FFF6210D  F8342D            mov.b   #2Dh, [r3] ; '-'
loc_FFF62110:
  ; XREF IN: 0xFFF6210A(Code_Near_Jump)
  FFF62110  EF71              mov.l   r7, r1
  FFF62112  710205            add     #0Ch+var_7, sp, r2
  FFF62115  6663              mov.l   #6, r3
  FFF62117  7F8F              smovf
  FFF62119  C5070B07          mov.b   0Ch+var_1[sp], 7[r7]
  FFF6211D  3F6705            rtsd    #14h, r6-r7
loc_FFF62120:
  ; XREF IN: 0xFFF620D1(Code_Near_Jump), 0xFFF620D9(Code_Near_Jump)
  FFF62120  FB2263CEF9FF      mov.l   #aM_5, r2; "******.*m         "  ; XREF OUT: 0xFFF9CE63:aM_5
  FFF62126  6693              mov.l   #9, r3
  FFF62128  EF71              mov.l   r7, r1
  FFF6212A  7F8F              smovf
  FFF6212C  3F6705            rtsd    #14h, r6-r7
loc_FFF6212F:
  ; XREF IN: 0xFFF620B5(Code_Near_Jump)
  FFF6212F  3F6705            rtsd    #14h, r6-r7
