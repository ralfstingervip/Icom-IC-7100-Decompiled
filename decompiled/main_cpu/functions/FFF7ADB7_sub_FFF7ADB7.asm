; ============================================================================
; Function: sub_FFF7ADB7
; Address:  0xFFF7ADB7 - 0xFFF7AE42 (size=139 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B138 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF5432C (sub_FFF54111) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF7C861 (sub_FFF7C861) [Code_Near_Call]
;   -> 0xFFF7BB04 (sub_FFF7BB04) [Code_Near_Call]
;   -> 0xFFF7C0B4 (sub_FFF7C0B4) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF7C451 (sub_FFF7C451) [Code_Near_Call]
;   -> 0xFFF7AC43 (sub_FFF7AC43) [Code_Near_Call]
; ============================================================================

sub_FFF7ADB7:
  ; XREF IN: 0xFFF1B138(Code_Near_Call), 0xFFF5432C(Code_Near_Call)
  FFF7ADB7  7EA6              push.l  r6
  FFF7ADB9  7100F0            add     #-10h, sp, sp
  FFF7ADBC  E302              mov.l   r2, 10h+var_10[sp]
  FFF7ADBE  A009              mov.l   r1, 10h+var_C[sp]
  FFF7ADC0  EC05              mov.l   10h+var_10[sp], r5
  FFF7ADC2  FB420000F07F      mov.l   #7FF00000h, r4
  FFF7ADC8  5345              and     r4, r5
  FFF7ADCA  FB62F07FF8FF      mov.l   #unk_FFF87FF0, r6  ; XREF OUT: 0xFFF87FF0:unk_FFF87FF0
  FFF7ADD0  4745              cmp     r4, r5
  FFF7ADD2  2056              beq.b   loc_FFF7AE28  ; XREF OUT: 0xFFF7AE28:loc_FFF7AE28
  FFF7ADD4  EC02              mov.l   10h+var_10[sp], r2
  FFF7ADD6  A809              mov.l   10h+var_C[sp], r1
  FFF7ADD8  FB329A999999      mov.l   #-66666666h, r3
  FFF7ADDE  FB429999E93F      mov.l   #3FE99999h, r4
  FFF7ADE4  057D1A00          bsr.a   sub_FFF7C861  ; XREF OUT: 0xFFF7C861:sub_FFF7C861
  FFF7ADE8  6101              cmp     #0, r1
  FFF7ADEA  2018              beq.b   loc_FFF7AE02  ; XREF OUT: 0xFFF7AE02:loc_FFF7AE02
  FFF7ADEC  EC02              mov.l   10h+var_10[sp], r2
  FFF7ADEE  A809              mov.l   10h+var_C[sp], r1
  FFF7ADF0  6603              mov.l   #0, r3
  FFF7ADF2  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7ADF8  050C0D00          bsr.a   sub_FFF7BB04  ; XREF OUT: 0xFFF7BB04:sub_FFF7BB04
  FFF7ADFC  6101              cmp     #0, r1
  FFF7ADFE  212A              bne.b   loc_FFF7AE28  ; XREF OUT: 0xFFF7AE28:loc_FFF7AE28
  FFF7AE00  2E38              bra.b   loc_FFF7AE38  ; XREF OUT: 0xFFF7AE38:loc_FFF7AE38
loc_FFF7AE02:
  ; XREF IN: 0xFFF7ADEA(Code_Near_Jump)
  FFF7AE02  EC02              mov.l   10h+var_10[sp], r2
  FFF7AE04  A809              mov.l   10h+var_C[sp], r1
  FFF7AE06  FD70D200000080    xor     #80000000h, r2
  FFF7AE0D  05A71200          bsr.a   sub_FFF7C0B4  ; XREF OUT: 0xFFF7C0B4:sub_FFF7C0B4
  FFF7AE11  EC64              mov.l   [r6], r4
  FFF7AE13  A86B              mov.l   4[r6], r3
  FFF7AE15  A082              mov.l   r2, 10h+var_8[sp]
  FFF7AE17  A089              mov.l   r1, 10h+var_4[sp]
  FFF7AE19  05220A00          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AE1D  A8E4              mov.l   8[r6], r4
  FFF7AE1F  A8EB              mov.l   0Ch[r6], r3
  FFF7AE21  051A0A00          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AE25  3F6605            rtsd    #14h, r6-r6
loc_FFF7AE28:
  ; XREF IN: 0xFFF7ADD2(Code_Near_Jump), 0xFFF7ADFE(Code_Near_Jump)
  FFF7AE28  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7AE2E  F84621            mov.l   #21h, [r4] ; '!'
  FFF7AE31  05201600          bsr.a   sub_FFF7C451  ; XREF OUT: 0xFFF7C451:sub_FFF7C451
  FFF7AE35  3F6605            rtsd    #14h, r6-r6
loc_FFF7AE38:
  ; XREF IN: 0xFFF7AE00(Code_Near_Jump)
  FFF7AE38  EC02              mov.l   10h+var_10[sp], r2
  FFF7AE3A  A809              mov.l   10h+var_C[sp], r1
  FFF7AE3C  3907FE            bsr.w   sub_FFF7AC43  ; XREF OUT: 0xFFF7AC43:sub_FFF7AC43
  FFF7AE3F  3F6605            rtsd    #14h, r6-r6
