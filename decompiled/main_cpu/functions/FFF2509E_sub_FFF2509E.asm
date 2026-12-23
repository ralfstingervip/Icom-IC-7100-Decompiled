; ============================================================================
; Function: sub_FFF2509E
; Address:  0xFFF2509E - 0xFFF2513C (size=158 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF251EC (sub_FFF251DA) [Code_Near_Call]
;   <- 0xFFF25341 (sub_FFF25296) [Code_Near_Call]
;   <- 0xFFF26250 (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF26ADE (sub_FFF26A6F) [Code_Near_Call]
;   <- 0xFFF271D3 (sub_FFF27052) [Code_Near_Call]
;   <- 0xFFF2730D (sub_FFF27237) [Code_Near_Call]
;   <- 0xFFF27754 (sub_FFF276EB) [Code_Near_Call]
;   <- 0xFFF27C9C (sub_FFF27B3C) [Code_Near_Call]
;   <- 0xFFF2A6DA (sub_FFF2A690) [Code_Near_Call]
;   <- 0xFFF2C598 (sub_FFF2C54B) [Code_Near_Call]
;   <- 0xFFF2C5B1 (sub_FFF2C54B) [Code_Near_Call]
;   <- 0xFFF30152 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF30416 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF3043C (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF37680 (sub_FFF37575) [Code_Near_Call]
;   <- 0xFFF37691 (sub_FFF37575) [Code_Near_Call]
;   <- 0xFFF3A934 (sub_FFF3A919) [Code_Near_Call]
;   <- 0xFFF3A947 (sub_FFF3A919) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; ============================================================================

sub_FFF2509E:
  ; XREF IN: 0xFFF251EC(Code_Near_Call), 0xFFF25341(Code_Near_Call), 0xFFF26250(Code_Near_Call), 0xFFF26ADE(Code_Near_Call), 0xFFF271D3(Code_Near_Call), 0xFFF2730D(Code_Near_Call), 0xFFF27754(Code_Near_Call), 0xFFF27C9C(Code_Near_Call), ... (+10)
  FFF2509E  6E69              pushm   r6-r9
  FFF250A0  6080              sub     #8, sp
  FFF250A2  EF36              mov.l   r3, r6
  FFF250A4  EF19              mov.l   r1, r9
  FFF250A6  EF01              mov.l   sp, r1
  FFF250A8  6653              mov.l   #5, r3
  FFF250AA  5B66              movu.b  r6, r6
  FFF250AC  EF47              mov.l   r4, r7
  FFF250AE  59081C            movu.b  8+arg_0[sp], r8
  FFF250B1  055959FF          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF250B5  6684              mov.l   #8, r4
  FFF250B7  6106              cmp     #0, r6
  FFF250B9  13                beq.s   loc_FFF250BC  ; XREF OUT: 0xFFF250BC:loc_FFF250BC
  FFF250BA  6694              mov.l   #9, r4
loc_FFF250BC:
  ; XREF IN: 0xFFF250B9(Code_Near_Jump)
  FFF250BC  5B77              movu.b  r7, r7
  FFF250BE  6107              cmp     #0, r7
  FFF250C0  2124              bne.b   loc_FFF250E4  ; XREF OUT: 0xFFF250E4:loc_FFF250E4
  FFF250C2  7145FD            add     #-3, r4, r5
  FFF250C5  6624              mov.l   #2, r4
  FFF250C7  6108              cmp     #0, r8
  FFF250C9  13                beq.s   loc_FFF250CC  ; XREF OUT: 0xFFF250CC:loc_FFF250CC
  FFF250CA  6664              mov.l   #6, r4
loc_FFF250CC:
  ; XREF IN: 0xFFF250C9(Code_Near_Jump)
  FFF250CC  6040              sub     #4, sp
  FFF250CE  8084              mov.b   r4, 0Ch+var_A[sp]
  FFF250D0  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF250D3  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF250D5  710104            add     #0Ch+var_8, sp, r1
  FFF250D8  6634              mov.l   #3, r4
  FFF250DA  6603              mov.l   #0, r3
  FFF250DC  EF92              mov.l   r9, r2
  FFF250DE  3966FF            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF250E1  3F6907            rtsd    #1Ch, r6-r9
loc_FFF250E4:
  ; XREF IN: 0xFFF250C0(Code_Near_Jump)
  FFF250E4  7146FA            add     #-6, r4, r6
  FFF250E7  6040              sub     #4, sp
  FFF250E9  6108              cmp     #0, r8
  FFF250EB  211F              bne.b   loc_FFF2510A  ; XREF OUT: 0xFFF2510A:loc_FFF2510A
  FFF250ED  3C0202            mov.b   #2, 0Ch+var_A[sp]
  FFF250F0  F8090103          mov.w   #301h, 0Ch+var_C[sp]
  FFF250F4  710104            add     #0Ch+var_8, sp, r1
  FFF250F7  6634              mov.l   #3, r4
  FFF250F9  6603              mov.l   #0, r3
  FFF250FB  EF92              mov.l   r9, r2
  FFF250FD  3947FF            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF25100  6240              add     #4, sp
  FFF25102  F994072E          mov.b   #2Eh, 7[r9] ; '.'
  FFF25106  6625              mov.l   #2, r5
  FFF25108  2E1D              bra.b   loc_FFF25125  ; XREF OUT: 0xFFF25125:loc_FFF25125
loc_FFF2510A:
  ; XREF IN: 0xFFF250EB(Code_Near_Jump)
  FFF2510A  3C0206            mov.b   #6, 0Ch+var_A[sp]
  FFF2510D  F8090103          mov.w   #301h, 0Ch+var_C[sp]
  FFF25111  710104            add     #0Ch+var_8, sp, r1
  FFF25114  6634              mov.l   #3, r4
  FFF25116  6603              mov.l   #0, r3
  FFF25118  EF92              mov.l   r9, r2
  FFF2511A  392AFF            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF2511D  6240              add     #4, sp
  FFF2511F  F994072E          mov.b   #2Eh, 7[r9] ; '.'
  FFF25123  6665              mov.l   #6, r5
loc_FFF25125:
  ; XREF IN: 0xFFF25108(Code_Near_Jump)
  FFF25125  6040              sub     #4, sp
  FFF25127  800D              mov.b   r5, 0Ch+var_B[sp]
  FFF25129  F80400            mov.b   #0, 0Ch+var_C[sp]
  FFF2512C  719208            add     #8, r9, r2
  FFF2512F  710107            add     #0Ch+var_5, sp, r1
  FFF25132  6603              mov.l   #0, r3
  FFF25134  5B64              movu.b  r6, r4
  FFF25136  3948FF            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF25139  3F6907            rtsd    #1Ch, r6-r9
