; ============================================================================
; Function: sub_FFF09993
; Address:  0xFFF09993 - 0xFFF099E7 (size=84 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF08C88 (sub_FFF08C88) [Code_Near_Call]
;   -> 0xFFF08D70 (sub_FFF08D70) [Code_Near_Call]
;   -> 0xFFF0911D (sub_FFF0911D) [Code_Near_Call]
;   -> 0xFFF08DD6 (sub_FFF08DD6) [Code_Near_Call]
; ============================================================================

sub_FFF09993:
  ; XREF IN: 0xFFF7DB44(Data_Offset)
  FFF09993  6E68              pushm   r6-r8
  FFF09995  5B17              movu.b  r1, r7
  FFF09997  FB12C6890000      mov.l   #byte_89C6, r1  ; XREF OUT: 0x000089C6:byte_89C6
  FFF0999D  39EBF2            bsr.w   sub_FFF08C88  ; XREF OUT: 0xFFF08C88:sub_FFF08C88
  FFF099A0  6628              mov.l   #2, r8
  FFF099A2  6616              mov.l   #1, r6
  FFF099A4  7701FFFF00        cmp     #0FFFFh, r1
  FFF099A9  2039              beq.b   loc_FFF099E2  ; XREF OUT: 0xFFF099E2:loc_FFF099E2
  FFF099AB  FB428282F8FF      mov.l   #unk_FFF88282, r4  ; XREF OUT: 0xFFF88282:unk_FFF88282
  FFF099B1  6C21              shll    #2, r1
  FFF099B3  4B14              add     r1, r4
  FFF099B5  B04D              movu.b  1[r4], r5
  FFF099B7  5841              movu.b  [r4], r1
  FFF099B9  B84B              movu.w  2[r4], r3
  FFF099BB  6105              cmp     #0, r5
  FFF099BD  200C              beq.b   loc_FFF099C9  ; XREF OUT: 0xFFF099C9:loc_FFF099C9
  FFF099BF  6115              cmp     #1, r5
  FFF099C1  200F              beq.b   loc_FFF099D0  ; XREF OUT: 0xFFF099D0:loc_FFF099D0
  FFF099C3  6125              cmp     #2, r5
  FFF099C5  2011              beq.b   loc_FFF099D6  ; XREF OUT: 0xFFF099D6:loc_FFF099D6
  FFF099C7  2E16              bra.b   loc_FFF099DD  ; XREF OUT: 0xFFF099DD:loc_FFF099DD
loc_FFF099C9:
  ; XREF IN: 0xFFF099BD(Code_Near_Jump)
  FFF099C9  EF72              mov.l   r7, r2
  FFF099CB  39A5F3            bsr.w   sub_FFF08D70  ; XREF OUT: 0xFFF08D70:sub_FFF08D70
  FFF099CE  2E0D              bra.b   loc_FFF099DB  ; XREF OUT: 0xFFF099DB:loc_FFF099DB
loc_FFF099D0:
  ; XREF IN: 0xFFF099C1(Code_Near_Jump)
  FFF099D0  EF72              mov.l   r7, r2
  FFF099D2  394BF7            bsr.w   sub_FFF0911D  ; XREF OUT: 0xFFF0911D:sub_FFF0911D
  FFF099D5  0E                bra.s   loc_FFF099DB  ; XREF OUT: 0xFFF099DB:loc_FFF099DB
loc_FFF099D6:
  ; XREF IN: 0xFFF099C5(Code_Near_Jump)
  FFF099D6  EF72              mov.l   r7, r2
  FFF099D8  39FEF3            bsr.w   sub_FFF08DD6  ; XREF OUT: 0xFFF08DD6:sub_FFF08DD6
loc_FFF099DB:
  ; XREF IN: 0xFFF099CE(Code_Near_Jump), 0xFFF099D5(Code_Near_Jump)
  FFF099DB  EF16              mov.l   r1, r6
loc_FFF099DD:
  ; XREF IN: 0xFFF099C7(Code_Near_Jump)
  FFF099DD  6106              cmp     #0, r6
  FFF099DF  1B                bne.s   loc_FFF099E2  ; XREF OUT: 0xFFF099E2:loc_FFF099E2
  FFF099E0  6608              mov.l   #0, r8
loc_FFF099E2:
  ; XREF IN: 0xFFF099A9(Code_Near_Jump), 0xFFF099DF(Code_Near_Jump)
  FFF099E2  EF81              mov.l   r8, r1
  FFF099E4  3F6803            rtsd    #0Ch, r6-r8
