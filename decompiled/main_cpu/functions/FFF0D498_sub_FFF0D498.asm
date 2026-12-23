; ============================================================================
; Function: sub_FFF0D498
; Address:  0xFFF0D498 - 0xFFF0D49E (size=276 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0D537 (sub_FFF0D4F9) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF3F8B9 (sub_FFF3F8B9) [Code_Near_Call]
;   -> 0xFFF0D3E6 (sub_FFF0D3E6) [Code_Near_Call]
;   -> 0xFFF0D444 (sub_FFF0D444) [Code_Near_Call]
;   -> 0xFFF0D47F (sub_FFF0D47F) [Code_Near_Call]
;   -> 0xFFF0E46C (sub_FFF0E46C) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF0D498..0xFFF0D49E ---
sub_FFF0D498:
  ; XREF IN: 0xFFF0D537(Code_Near_Call)
  FFF0D498  5B11              movu.b  r1, r1
  FFF0D49A  04422403          bra.a   loc_FFF3F8DC  ; XREF OUT: 0xFFF3F8DC:loc_FFF3F8DC
; --- Chunk 0xFFF3F8DC..0xFFF3F9EA ---
loc_FFF3F8DC:
  ; XREF IN: 0xFFF0D49A(Code_Near_Jump)
  FFF3F8DC  6E68              pushm   r6-r8
  FFF3F8DE  6080              sub     #8, sp
  FFF3F8E0  6608              mov.l   #0, r8
  FFF3F8E2  EF16              mov.l   r1, r6
  FFF3F8E4  7381E0FB01        add     #1FBE0h, r8, r1
  FFF3F8E9  C70804            mov.b   r8, 14h+var_10[sp]
  FFF3F8EC  EF02              mov.l   sp, r2
  FFF3F8EE  4381              sub     r8, r1
  FFF3F8F0  6613              mov.l   #1, r3
  FFF3F8F2  05BC7CFD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3F8F6  5804              movu.b  14h+var_14[sp], r4
  FFF3F8F8  738580DE01        add     #1DE80h, r8, r5
  FFF3F8FD  7614A000          mul     #0A0h, r4
  FFF3F901  FB72C3890000      mov.l   #byte_89C3, r7  ; XREF OUT: 0x000089C3:byte_89C3
  FFF3F907  FF2154            add     r5, r4, r1
  FFF3F90A  4381              sub     r8, r1
  FFF3F90C  754349            mov.l   #49h, r3 ; 'I'
  FFF3F90F  EF72              mov.l   r7, r2
  FFF3F911  059D7CFD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3F915  710304            add     #14h+var_10, sp, r3
  FFF3F918  5B62              movu.b  r6, r2
  FFF3F91A  EF71              mov.l   r7, r1
  FFF3F91C  399DFF            bsr.w   sub_FFF3F8B9  ; XREF OUT: 0xFFF3F8B9:sub_FFF3F8B9
  FFF3F91F  B105              movu.b  14h+var_10[sp], r5
  FFF3F921  EF16              mov.l   r1, r6
  FFF3F923  6105              cmp     #0, r5
  FFF3F925  3BB500            bne.w   loc_FFF3F9DA  ; XREF OUT: 0xFFF3F9DA:loc_FFF3F9DA
  FFF3F928  5804              movu.b  14h+var_14[sp], r4
  FFF3F92A  7385CDDE01        add     #1DECDh, r8, r5
  FFF3F92F  7614A000          mul     #0A0h, r4
  FFF3F933  FF2154            add     r5, r4, r1
  FFF3F936  4381              sub     r8, r1
  FFF3F938  754349            mov.l   #49h, r3 ; 'I'
  FFF3F93B  EF72              mov.l   r7, r2
  FFF3F93D  05717CFD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3F941  710304            add     #14h+var_10, sp, r3
  FFF3F944  EF71              mov.l   r7, r1
  FFF3F946  EF62              mov.l   r6, r2
  FFF3F948  3971FF            bsr.w   sub_FFF3F8B9  ; XREF OUT: 0xFFF3F8B9:sub_FFF3F8B9
  FFF3F94B  B105              movu.b  14h+var_10[sp], r5
  FFF3F94D  EF16              mov.l   r1, r6
  FFF3F94F  6105              cmp     #0, r5
  FFF3F951  3B8900            bne.w   loc_FFF3F9DA  ; XREF OUT: 0xFFF3F9DA:loc_FFF3F9DA
  FFF3F954  5801              movu.b  14h+var_14[sp], r1
  FFF3F956  0590DAFC          bsr.a   sub_FFF0D3E6  ; XREF OUT: 0xFFF0D3E6:sub_FFF0D3E6
  FFF3F95A  6101              cmp     #0, r1
  FFF3F95C  2026              beq.b   loc_FFF3F982  ; XREF OUT: 0xFFF3F982:loc_FFF3F982
  FFF3F95E  6605              mov.l   #0, r5
  FFF3F960  735141C501        add     #1C541h, r5, r1
  FFF3F965  4381              sub     r8, r1
  FFF3F967  754349            mov.l   #49h, r3 ; 'I'
  FFF3F96A  EF72              mov.l   r7, r2
  FFF3F96C  05427CFD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3F970  710304            add     #14h+var_10, sp, r3
  FFF3F973  EF71              mov.l   r7, r1
  FFF3F975  EF62              mov.l   r6, r2
  FFF3F977  3942FF            bsr.w   sub_FFF3F8B9  ; XREF OUT: 0xFFF3F8B9:sub_FFF3F8B9
  FFF3F97A  B105              movu.b  14h+var_10[sp], r5
  FFF3F97C  EF16              mov.l   r1, r6
  FFF3F97E  6105              cmp     #0, r5
  FFF3F980  215A              bne.b   loc_FFF3F9DA  ; XREF OUT: 0xFFF3F9DA:loc_FFF3F9DA
loc_FFF3F982:
  ; XREF IN: 0xFFF3F95C(Code_Near_Jump)
  FFF3F982  05C2DAFC          bsr.a   sub_FFF0D444  ; XREF OUT: 0xFFF0D444:sub_FFF0D444
  FFF3F986  6101              cmp     #0, r1
  FFF3F988  2026              beq.b   loc_FFF3F9AE  ; XREF OUT: 0xFFF3F9AE:loc_FFF3F9AE
  FFF3F98A  6605              mov.l   #0, r5
  FFF3F98C  73518AC501        add     #1C58Ah, r5, r1
  FFF3F991  4381              sub     r8, r1
  FFF3F993  754349            mov.l   #49h, r3 ; 'I'
  FFF3F996  EF72              mov.l   r7, r2
  FFF3F998  05167CFD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3F99C  710304            add     #14h+var_10, sp, r3
  FFF3F99F  EF71              mov.l   r7, r1
  FFF3F9A1  EF62              mov.l   r6, r2
  FFF3F9A3  3916FF            bsr.w   sub_FFF3F8B9  ; XREF OUT: 0xFFF3F8B9:sub_FFF3F8B9
  FFF3F9A6  B105              movu.b  14h+var_10[sp], r5
  FFF3F9A8  EF16              mov.l   r1, r6
  FFF3F9AA  6105              cmp     #0, r5
  FFF3F9AC  212E              bne.b   loc_FFF3F9DA  ; XREF OUT: 0xFFF3F9DA:loc_FFF3F9DA
loc_FFF3F9AE:
  ; XREF IN: 0xFFF3F988(Code_Near_Jump)
  FFF3F9AE  05D1DAFC          bsr.a   sub_FFF0D47F  ; XREF OUT: 0xFFF0D47F:sub_FFF0D47F
  FFF3F9B2  6101              cmp     #0, r1
  FFF3F9B4  2026              beq.b   loc_FFF3F9DA  ; XREF OUT: 0xFFF3F9DA:loc_FFF3F9DA
  FFF3F9B6  6605              mov.l   #0, r5
  FFF3F9B8  7351D7C501        add     #1C5D7h, r5, r1
  FFF3F9BD  4381              sub     r8, r1
  FFF3F9BF  754349            mov.l   #49h, r3 ; 'I'
  FFF3F9C2  EF72              mov.l   r7, r2
  FFF3F9C4  05EA7BFD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3F9C8  710304            add     #14h+var_10, sp, r3
  FFF3F9CB  EF71              mov.l   r7, r1
  FFF3F9CD  EF62              mov.l   r6, r2
  FFF3F9CF  39EAFE            bsr.w   sub_FFF3F8B9  ; XREF OUT: 0xFFF3F8B9:sub_FFF3F8B9
  FFF3F9D2  B105              movu.b  14h+var_10[sp], r5
  FFF3F9D4  EF16              mov.l   r1, r6
  FFF3F9D6  6105              cmp     #0, r5
  FFF3F9D8  2002              beq.b   loc_FFF3F9DA  ; XREF OUT: 0xFFF3F9DA:loc_FFF3F9DA
loc_FFF3F9DA:
  ; XREF IN: 0xFFF3F925(Code_Near_Jump), 0xFFF3F951(Code_Near_Jump), 0xFFF3F980(Code_Near_Jump), 0xFFF3F9AC(Code_Near_Jump), 0xFFF3F9B4(Code_Near_Jump), 0xFFF3F9D8(Code_Near_Jump)
  FFF3F9DA  B105              movu.b  14h+var_10[sp], r5
  FFF3F9DC  6105              cmp     #0, r5
  FFF3F9DE  17                beq.s   loc_FFF3F9E5  ; XREF OUT: 0xFFF3F9E5:loc_FFF3F9E5
  FFF3F9DF  6611              mov.l   #1, r1
  FFF3F9E1  058BEAFC          bsr.a   sub_FFF0E46C  ; XREF OUT: 0xFFF0E46C:sub_FFF0E46C
loc_FFF3F9E5:
  ; XREF IN: 0xFFF3F9DE(Code_Near_Jump)
  FFF3F9E5  EF61              mov.l   r6, r1
  FFF3F9E7  3F6805            rtsd    #14h, r6-r8
