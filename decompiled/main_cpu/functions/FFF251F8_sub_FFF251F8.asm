; ============================================================================
; Function: sub_FFF251F8
; Address:  0xFFF251F8 - 0xFFF25296 (size=158 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF520F4 (sub_FFF52032) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; ============================================================================

sub_FFF251F8:
  ; XREF IN: 0xFFF520F4(Code_Near_Call)
  FFF251F8  6E69              pushm   r6-r9
  FFF251FA  6080              sub     #8, sp
  FFF251FC  EF36              mov.l   r3, r6
  FFF251FE  EF19              mov.l   r1, r9
  FFF25200  EF01              mov.l   sp, r1
  FFF25202  6653              mov.l   #5, r3
  FFF25204  5B66              movu.b  r6, r6
  FFF25206  EF47              mov.l   r4, r7
  FFF25208  59081C            movu.b  8+arg_0[sp], r8
  FFF2520B  05FF57FF          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF2520F  6684              mov.l   #8, r4
  FFF25211  6106              cmp     #0, r6
  FFF25213  13                beq.s   loc_FFF25216  ; XREF OUT: 0xFFF25216:loc_FFF25216
  FFF25214  6694              mov.l   #9, r4
loc_FFF25216:
  ; XREF IN: 0xFFF25213(Code_Near_Jump)
  FFF25216  5B77              movu.b  r7, r7
  FFF25218  6107              cmp     #0, r7
  FFF2521A  2124              bne.b   loc_FFF2523E  ; XREF OUT: 0xFFF2523E:loc_FFF2523E
  FFF2521C  7145FD            add     #-3, r4, r5
  FFF2521F  6624              mov.l   #2, r4
  FFF25221  6108              cmp     #0, r8
  FFF25223  13                beq.s   loc_FFF25226  ; XREF OUT: 0xFFF25226:loc_FFF25226
  FFF25224  6664              mov.l   #6, r4
loc_FFF25226:
  ; XREF IN: 0xFFF25223(Code_Near_Jump)
  FFF25226  6040              sub     #4, sp
  FFF25228  8084              mov.b   r4, 0Ch+var_A[sp]
  FFF2522A  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF2522D  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF2522F  710105            add     #0Ch+var_7, sp, r1
  FFF25232  6624              mov.l   #2, r4
  FFF25234  6613              mov.l   #1, r3
  FFF25236  EF92              mov.l   r9, r2
  FFF25238  390CFE            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF2523B  3F6907            rtsd    #1Ch, r6-r9
loc_FFF2523E:
  ; XREF IN: 0xFFF2521A(Code_Near_Jump)
  FFF2523E  7146FA            add     #-6, r4, r6
  FFF25241  6040              sub     #4, sp
  FFF25243  6108              cmp     #0, r8
  FFF25245  211F              bne.b   loc_FFF25264  ; XREF OUT: 0xFFF25264:loc_FFF25264
  FFF25247  3C0202            mov.b   #2, 0Ch+var_A[sp]
  FFF2524A  F8090103          mov.w   #301h, 0Ch+var_C[sp]
  FFF2524E  710105            add     #0Ch+var_7, sp, r1
  FFF25251  6624              mov.l   #2, r4
  FFF25253  6613              mov.l   #1, r3
  FFF25255  EF92              mov.l   r9, r2
  FFF25257  39EDFD            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF2525A  6240              add     #4, sp
  FFF2525C  F994062E          mov.b   #2Eh, 6[r9] ; '.'
  FFF25260  6625              mov.l   #2, r5
  FFF25262  2E1D              bra.b   loc_FFF2527F  ; XREF OUT: 0xFFF2527F:loc_FFF2527F
loc_FFF25264:
  ; XREF IN: 0xFFF25245(Code_Near_Jump)
  FFF25264  3C0206            mov.b   #6, 0Ch+var_A[sp]
  FFF25267  F8090103          mov.w   #301h, 0Ch+var_C[sp]
  FFF2526B  710105            add     #0Ch+var_7, sp, r1
  FFF2526E  6624              mov.l   #2, r4
  FFF25270  6613              mov.l   #1, r3
  FFF25272  EF92              mov.l   r9, r2
  FFF25274  39D0FD            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF25277  6240              add     #4, sp
  FFF25279  F994062E          mov.b   #2Eh, 6[r9] ; '.'
  FFF2527D  6665              mov.l   #6, r5
loc_FFF2527F:
  ; XREF IN: 0xFFF25262(Code_Near_Jump)
  FFF2527F  6040              sub     #4, sp
  FFF25281  800D              mov.b   r5, 0Ch+var_B[sp]
  FFF25283  F80400            mov.b   #0, 0Ch+var_C[sp]
  FFF25286  719207            add     #7, r9, r2
  FFF25289  710107            add     #0Ch+var_5, sp, r1
  FFF2528C  6603              mov.l   #0, r3
  FFF2528E  5B64              movu.b  r6, r4
  FFF25290  39EEFD            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF25293  3F6907            rtsd    #1Ch, r6-r9
