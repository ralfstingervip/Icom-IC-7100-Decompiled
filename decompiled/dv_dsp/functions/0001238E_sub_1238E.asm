; ============================================================================
; Function: sub_1238E
; Address:  0x0001238E - 0x000123F7 (size=105 bytes, chunks=1)
; Callers (1):
;   <- 0x0001282C (sub_12737) [Code_Near_Call]
; ============================================================================

sub_1238E:
  ; XREF IN: 0x0001282C(Code_Near_Call)
  0001238E  AA31018B63        mov     *(#word_316C6), AR2  ; XREF OUT: 0x000316C6:word_316C6
  00012393  A931018B61        mov     *(#word_316C2), AR1  ; XREF OUT: 0x000316C2:word_316C2
  00012398  760050B8          mov     #50h, AR3
  0001239C  12A4B4            cmpu    AR2 < AR3, TC1
  0001239F  21                || nop
  000123A0  3C0A              mov     #0, AR2
  000123A2  9EF4              xccpart !TC1
  000123A4  760019B8          mov     #19h, AR3
  000123A8  1294B4            cmpu    AR1 < AR3, TC1
  000123AB  21                || nop
  000123AC  3C09              mov     #0, AR1
  000123AE  9EF4              xccpart !TC1
  000123B0  7DFFFF09          and     #0FFFFh, AR1, AC0
  000123B4  104504            sfts    AC0, #4, AC1
  000123B7  104306            add     AC0 << #6, AC1
  000123BA  7DFFFF0A          and     #0FFFFh, AR2, AC0
  000123BE  7A00010A          mov     #1 << #16, AC0
  000123C2  2501              || add AC0, AC1
  000123C4  7E838E00          or      #838Eh, AC0, AC0
  000123C8  2410              add     AC1, AC0
  000123CA  900B              mov     AC0, XAR3
  000123CC  A461              mov     *AR3, T0
  000123CE  760050B8          mov     #50h, AR3
  000123D2  401A              add     #1, AR2
  000123D4  12A4B4            cmpu    AR2 < AR3, TC1
  000123D7  21                || nop
  000123D8  046410            bcc     loc_123EB, TC1  ; XREF OUT: 0x000123EB:loc_123EB
  000123DB  3C0A              mov     #0, AR2
  000123DD  760019B8          mov     #19h, AR3
  000123E1  4019              add     #1, AR1
  000123E3  1294B4            cmpu    AR1 < AR3, TC1
  000123E6  21                || nop
  000123E7  3C09              mov     #0, AR1
  000123E9  9EF4              xccpart !TC1
loc_123EB:
  ; XREF IN: 0x000123D8(Code_Near_Jump)
  000123EB  CA31018B63        mov     AR2, *(#word_316C6)  ; XREF OUT: 0x000316C6:word_316C6
  000123F0  C931018B61        mov     AR1, *(#word_316C2)  ; XREF OUT: 0x000316C2:word_316C2
  000123F5  4804              ret
