; ============================================================================
; Function: sub_FFF0860D
; Address:  0xFFF0860D - 0xFFF086A4 (size=151 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF0735C (sub_FFF0735C) [Code_Near_Call]
;   -> 0xFFF073EA (sub_FFF073EA) [Code_Near_Call]
;   -> 0xFFF1A678 (sub_FFF1A678) [Code_Near_Call]
;   -> 0xFFF1A79B (sub_FFF1A79B) [Code_Near_Call]
; ============================================================================

sub_FFF0860D:
  ; XREF IN: 0xFFF7D7F4(Data_Offset)
  FFF0860D  6602              mov.l   #0, r2
  FFF0860F  5B11              movu.b  r1, r1
  FFF08611  0D                bra.s   loc_FFF08616  ; XREF OUT: 0xFFF08616:loc_FFF08616
loc_FFF08612:
  ; XREF IN: 0xFFF7D804(Data_Offset)
  FFF08612  6612              mov.l   #1, r2
  FFF08614  5B11              movu.b  r1, r1
loc_FFF08616:
  ; XREF IN: 0xFFF08611(Code_Near_Jump)
  FFF08616  6E68              pushm   r6-r8
  FFF08618  6080              sub     #8, sp
  FFF0861A  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF08620  EF13              mov.l   r1, r3
  FFF08622  EF27              mov.l   r2, r7
  FFF08624  6626              mov.l   #2, r6
  FFF08626  F55707            btst    #7, 7[r5].b
  FFF08629  2176              bne.b   loc_FFF0869F  ; XREF OUT: 0xFFF0869F:loc_FFF0869F
  FFF0862B  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF08631  F457              btst    #7, [r5].b
  FFF08633  FCDB42            scgeu.l r4
  FFF08636  7E04              not     r4
  FFF08638  F456              btst    #6, [r5].b
  FFF0863A  FCDB52            scgeu.l r5
  FFF0863D  FC3354            tst     r5, r4
  FFF08640  215F              bne.b   loc_FFF0869F  ; XREF OUT: 0xFFF0869F:loc_FFF0869F
  FFF08642  FB8262340000      mov.l   #byte_3462, r8  ; XREF OUT: 0x00003462:byte_3462
  FFF08648  5885              movu.b  [r8], r5
  FFF0864A  6115              cmp     #1, r5
  FFF0864C  2153              bne.b   loc_FFF0869F  ; XREF OUT: 0xFFF0869F:loc_FFF0869F
  FFF0864E  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF08654  F456              btst    #6, [r5].b
  FFF08656  2149              bne.b   loc_FFF0869F  ; XREF OUT: 0xFFF0869F:loc_FFF0869F
  FFF08658  FB22C6890000      mov.l   #byte_89C6, r2  ; XREF OUT: 0x000089C6:byte_89C6
  FFF0865E  EF01              mov.l   sp, r1
  FFF08660  5B33              movu.b  r3, r3
  FFF08662  39FAEC            bsr.w   sub_FFF0735C  ; XREF OUT: 0xFFF0735C:sub_FFF0735C
  FFF08665  EF01              mov.l   sp, r1
  FFF08667  710F04            add     #14h+var_10, sp, r15
  FFF0866A  3980ED            bsr.w   sub_FFF073EA  ; XREF OUT: 0xFFF073EA:sub_FFF073EA
  FFF0866D  B105              movu.b  14h+var_10[sp], r5
  FFF0866F  6105              cmp     #0, r5
  FFF08671  212E              bne.b   loc_FFF0869F  ; XREF OUT: 0xFFF0869F:loc_FFF0869F
  FFF08673  598405            movu.b  5[r8], r4
  FFF08676  B109              movu.b  14h+var_F[sp], r1
  FFF08678  FDC145            shll    #1, r4, r5
  FFF0867B  6215              add     #1, r5
  FFF0867D  4F51              mul     r5, r1
  FFF0867F  6881              shlr    #8, r1
  FFF08681  4341              sub     r4, r1
  FFF08683  06018106          sub     6[r8].b, r1
  FFF08687  5B72              movu.b  r7, r2
  FFF08689  CF11              mov.b   r1, r1
  FFF0868B  05ED1F01          bsr.a   sub_FFF1A678  ; XREF OUT: 0xFFF1A678:sub_FFF1A678
  FFF0868F  050C2101          bsr.a   sub_FFF1A79B  ; XREF OUT: 0xFFF1A79B:sub_FFF1A79B
  FFF08693  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF08699  F056              bset    #6, [r5].b
  FFF0869B  F054              bset    #4, [r5].b
  FFF0869D  6606              mov.l   #0, r6
loc_FFF0869F:
  ; XREF IN: 0xFFF08629(Code_Near_Jump), 0xFFF08640(Code_Near_Jump), 0xFFF0864C(Code_Near_Jump), 0xFFF08656(Code_Near_Jump), 0xFFF08671(Code_Near_Jump)
  FFF0869F  EF61              mov.l   r6, r1
  FFF086A1  3F6805            rtsd    #14h, r6-r8
