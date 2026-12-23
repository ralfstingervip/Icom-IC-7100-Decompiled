; ============================================================================
; Function: sub_FFF74A9C
; Address:  0xFFF74A9C - 0xFFF74B29 (size=141 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF74BFA (sub_FFF74BA4) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF747FB (sub_FFF747FB) [Code_Near_Call]
;   -> 0xFFF77385 (sub_FFF77385) [Code_Near_Call]
;   -> 0xFFF749EB (sub_FFF749EB) [Code_Near_Call]
;   -> 0xFFF773A0 (sub_FFF773A0) [Code_Near_Call]
;   -> 0xFFF7736E (sub_FFF7736E) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
; ============================================================================

sub_FFF74A9C:
  ; XREF IN: 0xFFF74BFA(Code_Near_Call)
  FFF74A9C  6E6B              pushm   r6-r11
  FFF74A9E  7100EC            add     #-14h, sp, sp
  FFF74AA1  ED180D            mov.l   34h[r1], r8
  FFF74AA4  EF4A              mov.l   r4, r10
  FFF74AA6  EF36              mov.l   r3, r6
  FFF74AA8  EF19              mov.l   r1, r9
  FFF74AAA  EF04              mov.l   sp, r4
  FFF74AAC  710304            add     #14h+var_10, sp, r3
  FFF74AAF  EF81              mov.l   r8, r1
  FFF74AB1  EF27              mov.l   r2, r7
  FFF74AB3  3948FD            bsr.w   sub_FFF747FB  ; XREF OUT: 0xFFF747FB:sub_FFF747FB
  FFF74AB6  6101              cmp     #0, r1
  FFF74AB8  296E              blt.b   loc_FFF74B26  ; XREF OUT: 0xFFF74B26:loc_FFF74B26
  FFF74ABA  710104            add     #14h+var_10, sp, r1
  FFF74ABD  ED0B02            mov.l   14h+var_C[sp], r11
  FFF74AC0  05C52800          bsr.a   sub_FFF77385  ; XREF OUT: 0xFFF77385:sub_FFF77385
  FFF74AC4  7EA8              push.l  r8
  FFF74AC6  660F              mov.l   #0, r15
  FFF74AC8  7EAF              push.l  r15
  FFF74ACA  7EA6              push.l  r6
  FFF74ACC  7EA6              push.l  r6
  FFF74ACE  7EA6              push.l  r6
  FFF74AD0  FB22DBF7F9FF      mov.l   #asc_FFF9F7DB, r2; "."  ; XREF OUT: 0xFFF9F7DB:asc_FFF9F7DB
  FFF74AD6  EFB1              mov.l   r11, r1
  FFF74AD8  EF73              mov.l   r7, r3
  FFF74ADA  EFA4              mov.l   r10, r4
  FFF74ADC  390FFF            bsr.w   sub_FFF749EB  ; XREF OUT: 0xFFF749EB:sub_FFF749EB
  FFF74ADF  710014            add     #14h, sp, sp
  FFF74AE2  5D9501            movu.w  2[r9], r5
  FFF74AE5  7C45              btst    #4, r5
  FFF74AE7  14                beq.s   loc_FFF74AEB  ; XREF OUT: 0xFFF74AEB:loc_FFF74AEB
  FFF74AE8  6603              mov.l   #0, r3
  FFF74AEA  0C                bra.s   loc_FFF74AEE  ; XREF OUT: 0xFFF74AEE:loc_FFF74AEE
loc_FFF74AEB:
  ; XREF IN: 0xFFF74AE7(Code_Near_Jump)
  FFF74AEB  ED9304            mov.l   10h[r9], r3
loc_FFF74AEE:
  ; XREF IN: 0xFFF74AEA(Code_Near_Jump)
  FFF74AEE  7EA8              push.l  r8
  FFF74AF0  660F              mov.l   #0, r15
  FFF74AF2  7EAF              push.l  r15
  FFF74AF4  7EA6              push.l  r6
  FFF74AF6  7EA6              push.l  r6
  FFF74AF8  7EA6              push.l  r6
  FFF74AFA  ED9409            mov.l   24h[r9], r4
  FFF74AFD  FB22D8F7F9FF      mov.l   #asc_FFF9F7D8, r2; ".."  ; XREF OUT: 0xFFF9F7D8:asc_FFF9F7D8
  FFF74B03  71B120            add     #20h, r11, r1 ; ' '
  FFF74B06  39E5FE            bsr.w   sub_FFF749EB  ; XREF OUT: 0xFFF749EB:sub_FFF749EB
  FFF74B09  710014            add     #14h, sp, sp
  FFF74B0C  710104            add     #14h+var_10, sp, r1
  FFF74B0F  FB2A0004          mov.l   #400h, r2
  FFF74B13  058D2800          bsr.a   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
  FFF74B17  710104            add     #14h+var_10, sp, r1
  FFF74B1A  6602              mov.l   #0, r2
  FFF74B1C  05522800          bsr.a   sub_FFF7736E  ; XREF OUT: 0xFFF7736E:sub_FFF7736E
  FFF74B20  710104            add     #14h+var_10, sp, r1
  FFF74B23  3943D5            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
loc_FFF74B26:
  ; XREF IN: 0xFFF74AB8(Code_Near_Jump)
  FFF74B26  3F6B0B            rtsd    #2Ch, r6-r11
