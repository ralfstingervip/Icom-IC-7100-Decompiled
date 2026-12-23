; ============================================================================
; Function: sub_2668F
; Address:  0x0002668F - 0x00026766 (size=215 bytes, chunks=1)
; Callers (1):
;   <- 0x000267A0 (sub_26766) [Code_Near_Call]
; Callees (4):
;   -> 0x00028F54 (sub_28F54) [Code_Near_Call]
;   -> 0x0002A509 (sub_2A509) [Code_Near_Call]
;   -> 0x0002B624 (sub_2B624) [Code_Near_Call]
;   -> 0x00028FC3 (sub_28FC3) [Code_Near_Call]
; ============================================================================

sub_2668F:
  ; XREF IN: 0x000267A0(Code_Near_Call)
  0002668F  3876              psh     T3, T2
  00026691  50D5              pshboth XAR5
  00026693  50E5              pshboth XAR6
  00026695  EC21DE            amar    *AR1, XAR5
  00026698  51F5              || pshboth XAR7
  0002669A  4EFA              aadd    #-6, SP
  0002669C  EC41EE            amar    *AR2, XAR6
  0002669F  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000266A1  EC01FE            amar    *AR0, XAR7
  000266A4  ECC19E            amar    *AR6, XAR1
  000266A7  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  000266A9  ECA18E            amar    *AR5, XAR0
  000266AC  76001848          mov     #18h, T0
  000266B0  6C028F54          call    sub_28F54  ; XREF OUT: 0x00028F54:sub_28F54
  000266B4  EDA108            mov     dbl(*AR5), AC0
  000266B7  10053F            sfts    AC0, #-1
  000266BA  6C02A509          call    sub_2A509  ; XREF OUT: 0x0002A509:sub_2A509
  000266BE  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  000266C1  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000266C4  76001748          mov     #17h, T0
  000266C8  6C02B624          call    sub_2B624  ; XREF OUT: 0x0002B624:sub_2B624
  000266CC  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000266CF  190194            || and #1, T0, AR1
  000266D2  3C2A              mov     #2, AR2
  000266D4  114501            || sfts AC0, #1, AC1
  000266D7  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  000266D9  2390              || mov AR1, AC0
  000266DB  1294A0            cmp     AR1 < AR2, TC1
  000266DE  2B10              || or AC1, AC0
  000266E0  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  000266E3  3D07              || mov #0, T3
  000266E5  04646D            bcc     loc_26755, TC1  ; XREF OUT: 0x00026755:loc_26755
  000266E8  EDA118            mov     dbl(*AR5), AC1
  000266EB  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000266EE  120010            cmp     AC0 == AC1, TC1
  000266F1  046461            bcc     loc_26755, TC1  ; XREF OUT: 0x00026755:loc_26755
  000266F4  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000266F7  ECC18E            amar    *AR6, XAR0
  000266FA  76001848          mov     #18h, T0
  000266FE  2395              || mov AR1, T1
  00026700  6C028FC3          call    sub_28FC3  ; XREF OUT: 0x00028FC3:sub_28FC3
  00026704  2247              mov     T0, T3
  00026706  3D76              || mov #7, T2
  00026708  1402D4            aadd    #2, AR5
loc_2670B:
  ; XREF IN: 0x00026752(Code_Near_Jump)
  0002670B  EDA308            mov     dbl(*AR5+), AC0
  0002670E  10053F            sfts    AC0, #-1
  00026711  6C02A509          call    sub_2A509  ; XREF OUT: 0x0002A509:sub_2A509
  00026715  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026718  ED0808            mov     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002671B  76001748          mov     #17h, T0
  0002671F  6C02B624          call    sub_2B624  ; XREF OUT: 0x0002B624:sub_2B624
  00026723  ED0808            mov     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026726  190194            || and #1, T0, AR1
  00026729  104501            sfts    AC0, #1, AC1
  0002672C  2290              mov     AR1, AC0
  0002672E  2A10              or      AC1, AC0
  00026730  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026733  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  00026735  ED0808            mov     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026738  ECC18E            amar    *AR6, XAR0
  0002673B  76001848          mov     #18h, T0
  0002673F  6C028FC3          call    sub_28FC3  ; XREF OUT: 0x00028FC3:sub_28FC3
  00026743  124870            cmp     T0 >= T3, TC1
  00026746  6464              bcc     loc_26750, TC1  ; XREF OUT: 0x00026750:loc_26750
  00026748  ED0808            mov     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002674B  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002674E  2347              || mov T0, T3
loc_26750:
  ; XREF IN: 0x00026746(Code_Near_Jump)
  00026750  4216              sub     #1, T2
  00026752  0416B6            bcc     loc_2670B, T2 != #0  ; XREF OUT: 0x0002670B:loc_2670B
loc_26755:
  ; XREF IN: 0x000266E5(Code_Near_Jump), 0x000266F1(Code_Near_Jump)
  00026755  C7E1              mov     T3, *AR7
  00026757  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002675A  4E06              aadd    #6, SP
  0002675C  50F4              popboth XAR7
  0002675E  50E4              popboth XAR6
  00026760  50D4              popboth XAR5
  00026762  3A76              pop     T3, T2
  00026764  4804              ret
