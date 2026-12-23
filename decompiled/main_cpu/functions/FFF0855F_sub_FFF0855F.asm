; ============================================================================
; Function: sub_FFF0855F
; Address:  0xFFF0855F - 0xFFF0860D (size=174 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF0735C (sub_FFF0735C) [Code_Near_Call]
;   -> 0xFFF073EA (sub_FFF073EA) [Code_Near_Call]
;   -> 0xFFF072F3 (sub_FFF072F3) [Code_Near_Call]
;   -> 0xFFF2BE08 (sub_FFF2BE08) [Code_Near_Call]
;   -> 0xFFF3D0C2 (sub_FFF3D0C2) [Code_Near_Call]
; ============================================================================

sub_FFF0855F:
  ; XREF IN: 0xFFF7D864(Data_Offset)
  FFF0855F  6603              mov.l   #0, r3
  FFF08561  EF32              mov.l   r3, r2
  FFF08563  5B11              movu.b  r1, r1
  FFF08565  2E39              bra.b   loc_FFF0859E  ; XREF OUT: 0xFFF0859E:loc_FFF0859E
loc_FFF08567:
  ; XREF IN: 0xFFF7D874(Data_Offset)
  FFF08567  6693              mov.l   #9, r3
  FFF08569  6602              mov.l   #0, r2
  FFF0856B  5B11              movu.b  r1, r1
  FFF0856D  2E31              bra.b   loc_FFF0859E  ; XREF OUT: 0xFFF0859E:loc_FFF0859E
loc_FFF0856F:
  ; XREF IN: 0xFFF7D884(Data_Offset)
  FFF0856F  6613              mov.l   #1, r3
  FFF08571  6602              mov.l   #0, r2
  FFF08573  5B11              movu.b  r1, r1
  FFF08575  2E29              bra.b   loc_FFF0859E  ; XREF OUT: 0xFFF0859E:loc_FFF0859E
loc_FFF08577:
  ; XREF IN: 0xFFF7D894(Data_Offset)
  FFF08577  6613              mov.l   #1, r3
  FFF08579  EF32              mov.l   r3, r2
  FFF0857B  5B11              movu.b  r1, r1
  FFF0857D  2E21              bra.b   loc_FFF0859E  ; XREF OUT: 0xFFF0859E:loc_FFF0859E
loc_FFF0857F:
  ; XREF IN: 0xFFF7D8A4(Data_Offset)
  FFF0857F  6663              mov.l   #6, r3
  FFF08581  6602              mov.l   #0, r2
  FFF08583  5B11              movu.b  r1, r1
  FFF08585  2E19              bra.b   loc_FFF0859E  ; XREF OUT: 0xFFF0859E:loc_FFF0859E
loc_FFF08587:
  ; XREF IN: 0xFFF7D8B4(Data_Offset)
  FFF08587  6673              mov.l   #7, r3
  FFF08589  6602              mov.l   #0, r2
  FFF0858B  5B11              movu.b  r1, r1
  FFF0858D  2E11              bra.b   loc_FFF0859E  ; XREF OUT: 0xFFF0859E:loc_FFF0859E
loc_FFF0858F:
  ; XREF IN: 0xFFF7D8C4(Data_Offset)
  FFF0858F  75436A            mov.l   #6Ah, r3 ; 'j'
  FFF08592  6612              mov.l   #1, r2
  FFF08594  5B11              movu.b  r1, r1
  FFF08596  08                bra.s   loc_FFF0859E  ; XREF OUT: 0xFFF0859E:loc_FFF0859E
loc_FFF08597:
  ; XREF IN: 0xFFF7D8D4(Data_Offset)
  FFF08597  75436B            mov.l   #6Bh, r3 ; 'k'
  FFF0859A  6612              mov.l   #1, r2
  FFF0859C  5B11              movu.b  r1, r1
loc_FFF0859E:
  ; XREF IN: 0xFFF08565(Code_Near_Jump), 0xFFF0856D(Code_Near_Jump), 0xFFF08575(Code_Near_Jump), 0xFFF0857D(Code_Near_Jump), 0xFFF08585(Code_Near_Jump), 0xFFF0858D(Code_Near_Jump), 0xFFF08596(Code_Near_Jump)
  FFF0859E  6E68              pushm   r6-r8
  FFF085A0  6080              sub     #8, sp
  FFF085A2  EF15              mov.l   r1, r5
  FFF085A4  EF27              mov.l   r2, r7
  FFF085A6  5F38              movu.w  r3, r8
  FFF085A8  FB22C6890000      mov.l   #byte_89C6, r2  ; XREF OUT: 0x000089C6:byte_89C6
  FFF085AE  EF01              mov.l   sp, r1
  FFF085B0  5B53              movu.b  r5, r3
  FFF085B2  39AAED            bsr.w   sub_FFF0735C  ; XREF OUT: 0xFFF0735C:sub_FFF0735C
  FFF085B5  EF01              mov.l   sp, r1
  FFF085B7  710F04            add     #14h+var_10, sp, r15
  FFF085BA  3930EE            bsr.w   sub_FFF073EA  ; XREF OUT: 0xFFF073EA:sub_FFF073EA
  FFF085BD  B105              movu.b  14h+var_10[sp], r5
  FFF085BF  6626              mov.l   #2, r6
  FFF085C1  6105              cmp     #0, r5
  FFF085C3  2145              bne.b   loc_FFF08608  ; XREF OUT: 0xFFF08608:loc_FFF08608
  FFF085C5  5B77              movu.b  r7, r7
  FFF085C7  FDC585            shll    #5, r8, r5
  FFF085CA  6107              cmp     #0, r7
  FFF085CC  201F              beq.b   loc_FFF085EB  ; XREF OUT: 0xFFF085EB:loc_FFF085EB
  FFF085CE  FB621C1DF8FF      mov.l   #unk_FFF81D1C, r6  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF085D4  4B56              add     r5, r6
  FFF085D6  B463              movu.b  10h[r6], r3
  FFF085D8  B362              movu.b  0Ch[r6], r2
  FFF085DA  B109              movu.b  14h+var_F[sp], r1
  FFF085DC  3917ED            bsr.w   sub_FFF072F3  ; XREF OUT: 0xFFF072F3:sub_FFF072F3
  FFF085DF  EC65              mov.l   [r6], r5
  FFF085E1  C351              mov.b   r1, [r5]
  FFF085E3  EF81              mov.l   r8, r1
  FFF085E5  05233802          bsr.a   sub_FFF2BE08  ; XREF OUT: 0xFFF2BE08:sub_FFF2BE08
  FFF085E9  2E1D              bra.b   loc_FFF08606  ; XREF OUT: 0xFFF08606:loc_FFF08606
loc_FFF085EB:
  ; XREF IN: 0xFFF085CC(Code_Near_Jump)
  FFF085EB  FB628072F8FF      mov.l   #unk_FFF87280, r6  ; XREF OUT: 0xFFF87280:unk_FFF87280
  FFF085F1  4B56              add     r5, r6
  FFF085F3  B463              movu.b  10h[r6], r3
  FFF085F5  B362              movu.b  0Ch[r6], r2
  FFF085F7  B109              movu.b  14h+var_F[sp], r1
  FFF085F9  39FAEC            bsr.w   sub_FFF072F3  ; XREF OUT: 0xFFF072F3:sub_FFF072F3
  FFF085FC  EC65              mov.l   [r6], r5
  FFF085FE  C351              mov.b   r1, [r5]
  FFF08600  5B81              movu.b  r8, r1
  FFF08602  05C04A03          bsr.a   sub_FFF3D0C2  ; XREF OUT: 0xFFF3D0C2:sub_FFF3D0C2
loc_FFF08606:
  ; XREF IN: 0xFFF085E9(Code_Near_Jump)
  FFF08606  6606              mov.l   #0, r6
loc_FFF08608:
  ; XREF IN: 0xFFF085C3(Code_Near_Jump)
  FFF08608  EF61              mov.l   r6, r1
  FFF0860A  3F6805            rtsd    #14h, r6-r8
