; ============================================================================
; Function: sub_FFF41173
; Address:  0xFFF41173 - 0xFFF411F8 (size=133 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40924 (sub_FFF408D6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF410A8 (sub_FFF410A8) [Code_Near_Call]
; ============================================================================

sub_FFF41173:
  ; XREF IN: 0xFFF40924(Code_Near_Call)
  FFF41173  7EA6              push.l  r6
  FFF41175  6080              sub     #8, sp
  FFF41177  5F16              movu.w  r1, r6
  FFF41179  6605              mov.l   #0, r5
  FFF4117B  9085              mov.w   r5, 8+var_4[sp]
  FFF4117D  D305              mov.w   r5, 8+var_8[sp]
  FFF4117F  EF02              mov.l   sp, r2
  FFF41181  710104            add     #8+var_4, sp, r1
  FFF41184  EF63              mov.l   r6, r3
  FFF41186  3922FF            bsr.w   sub_FFF410A8  ; XREF OUT: 0xFFF410A8:sub_FFF410A8
  FFF41189  6101              cmp     #0, r1
  FFF4118B  202B              beq.b   loc_FFF411B6  ; XREF OUT: 0xFFF411B6:loc_FFF411B6
  FFF4118D  9884              mov.w   8+var_4[sp], r4
  FFF4118F  FB3EA0E400        mov.l   #byte_E4A0, r3  ; XREF OUT: 0x0000E4A0:byte_E4A0
  FFF41194  FF3543            mul     r4, r3, r5
  FFF41197  FB1E008000        mov.l   #byte_8000, r1  ; XREF OUT: 0x00008000:byte_8000
  FFF4119C  FC2315            div     r1, r5
  FFF4119F  DC02              mov.w   8+var_8[sp], r2
  FFF411A1  FB4236370000      mov.l   #byte_3736, r4  ; XREF OUT: 0x00003736:byte_3736
  FFF411A7  D345              mov.w   r5, [r4]
  FFF411A9  FF3523            mul     r2, r3, r5
  FFF411AC  FC2315            div     r1, r5
  FFF411AF  904D              mov.w   r5, 2[r4]
  FFF411B1  F949022DCC        mov.w   #-33D3h, 4[r4]
loc_FFF411B6:
  ; XREF IN: 0xFFF4118B(Code_Near_Jump)
  FFF411B6  EF02              mov.l   sp, r2
  FFF411B8  710104            add     #8+var_4, sp, r1
  FFF411BB  EF63              mov.l   r6, r3
  FFF411BD  39EBFE            bsr.w   sub_FFF410A8  ; XREF OUT: 0xFFF410A8:sub_FFF410A8
  FFF411C0  6101              cmp     #0, r1
  FFF411C2  2033              beq.b   loc_FFF411F5  ; XREF OUT: 0xFFF411F5:loc_FFF411F5
  FFF411C4  FB2236370000      mov.l   #byte_3736, r2  ; XREF OUT: 0x00003736:byte_3736
  FFF411CA  B5A5              movu.b  16h[r2], r5
  FFF411CC  FB32A075F8FF      mov.l   #unk_FFF875A0, r3  ; XREF OUT: 0xFFF875A0:unk_FFF875A0
  FFF411D2  6C35              shll    #3, r5
  FFF411D4  4B53              add     r5, r3
  FFF411D6  EC34              mov.l   [r3], r4
  FFF411D8  9881              mov.w   8+var_4[sp], r1
  FFF411DA  DC0F              mov.w   8+var_8[sp], r15
  FFF411DC  FF3514            mul     r1, r4, r5
  FFF411DF  FB1E008000        mov.l   #byte_8000, r1  ; XREF OUT: 0x00008000:byte_8000
  FFF411E4  FC2315            div     r1, r5
  FFF411E7  912D              mov.w   r5, 0Ah[r2]
  FFF411E9  FF35F4            mul     r15, r4, r5
  FFF411EC  FC2315            div     r1, r5
  FFF411EF  91A5              mov.w   r5, 0Ch[r2]
  FFF411F1  A83D              mov.l   4[r3], r5
  FFF411F3  91AD              mov.w   r5, 0Eh[r2]
loc_FFF411F5:
  ; XREF IN: 0xFFF411C2(Code_Near_Jump)
  FFF411F5  3F6603            rtsd    #0Ch, r6-r6
