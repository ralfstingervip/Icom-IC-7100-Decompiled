; ============================================================================
; Function: sub_FFF283D4
; Address:  0xFFF283D4 - 0xFFF283E5 (size=109 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF28553 (sub_FFF284F7) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF45418 (sub_FFF45418) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF1AD00 (sub_FFF1AD00) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF28217 (sub_FFF28217) [Code_Near_Call]
;   -> 0xFFF28311 (sub_FFF28311) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9E968: 'DV DSP: .  -'
; ============================================================================

; --- Chunk 0xFFF283D4..0xFFF283E5 ---
sub_FFF283D4:
  ; XREF IN: 0xFFF28553(Code_Near_Call)
  FFF283D4  7EA6              push.l  r6
  FFF283D6  EF16              mov.l   r1, r6
  FFF283D8  6241              add     #4, r1
  FFF283DA  3937FF            bsr.w   sub_FFF28311  ; XREF OUT: 0xFFF28311:sub_FFF28311
  FFF283DD  716125            add     #25h, r6, r1 ; '%'
  FFF283E0  7EB6              pop     r6
  FFF283E2  386FFF            bra.w   loc_FFF28351  ; XREF OUT: 0xFFF28351:loc_FFF28351
; --- Chunk 0xFFF28351..0xFFF283AD ---
loc_FFF28351:
  ; XREF IN: 0xFFF283E2(Code_Near_Jump)
  FFF28351  6E69              pushm   r6-r9
  FFF28353  7100E4            add     #-1Ch, sp, sp
  FFF28356  EF19              mov.l   r1, r9
  FFF28358  05C0D001          bsr.a   sub_FFF45418  ; XREF OUT: 0xFFF45418:sub_FFF45418
  FFF2835C  EF16              mov.l   r1, r6
  FFF2835E  6648              mov.l   #4, r8
  FFF28360  EF07              mov.l   sp, r7
loc_FFF28362:
  ; XREF IN: 0xFFF2836E(Code_Near_Jump)
  FFF28362  FD3861            movu.b  [r6+], r1
  FFF28365  05F325FF          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF28369  FD2071            mov.b   r1, [r7+]
  FFF2836C  6018              sub     #1, r8
  FFF2836E  21F4              bne.b   loc_FFF28362  ; XREF OUT: 0xFFF28362:loc_FFF28362
  FFF28370  EF02              mov.l   sp, r2
  FFF28372  710104            add     #28h+var_24, sp, r1
  FFF28375  6643              mov.l   #4, r3
  FFF28377  058929FF          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF2837B  FB2268E9F9FF      mov.l   #aDvDsp, r2; "DV DSP: .  -"  ; XREF OUT: 0xFFF9E968:aDvDsp
  FFF28381  71010C            add     #28h+var_1C, sp, r1
  FFF28384  058327FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF28388  C5000513          mov.b   28h+var_23[sp], 28h+var_15[sp]
  FFF2838C  C5000615          mov.b   28h+var_22[sp], 28h+var_13[sp]
  FFF28390  C5000716          mov.b   28h+var_21[sp], 28h+var_12[sp]
  FFF28394  C5000818          mov.b   28h+var_20[sp], 28h+var_10[sp]
  FFF28398  C5000919          mov.b   28h+var_1F[sp], 28h+var_F[sp]
  FFF2839C  C5000A1A          mov.b   28h+var_1E[sp], 28h+var_E[sp]
  FFF283A0  71020C            add     #28h+var_1C, sp, r2
  FFF283A3  66F3              mov.l   #0Fh, r3
  FFF283A5  EF91              mov.l   r9, r1
  FFF283A7  3970FE            bsr.w   sub_FFF28217  ; XREF OUT: 0xFFF28217:sub_FFF28217
  FFF283AA  3F690B            rtsd    #2Ch, r6-r9 ; ','
