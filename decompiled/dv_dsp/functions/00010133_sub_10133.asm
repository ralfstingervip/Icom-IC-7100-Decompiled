; ============================================================================
; Function: sub_10133
; Address:  0x00010133 - 0x0001017B (size=72 bytes, chunks=1)
; Callers (2):
;   <- 0x00010803 (sub_1017B) [Code_Near_Call]
;   <- 0x00010806 (sub_1017B) [Code_Near_Call]
; Callees (1):
;   -> 0x00019811 (sub_19811) [Code_Near_Call]
; ============================================================================

sub_10133:
  ; XREF IN: 0x00010803(Code_Near_Call), 0x00010806(Code_Near_Call)
  00010133  50D5              pshboth XAR5
  00010135  20                nop
  00010136  20                nop
  00010137  20                nop
  00010138  EC01DE            amar    *AR0, XAR5
  0001013B  76006418          mov     #64h, AC1
  0001013F  DF31050045AD      mov     uns(*(#word_8B5A)), AC0  ; XREF OUT: 0x00008B5A:word_8B5A
  00010145  6C019811          call    sub_19811  ; XREF OUT: 0x00019811:sub_19811
  00010149  2209              mov     AC0, AR1
  0001014B  7ACCCD1A          mov     #-3333h << #16, AC1
  0001014F  5390              || mov AR1, hi(AC0)
  00010151  109700            sftl    AC1, #0, AC2
  00010154  7AFFFF14          and     #0FFFFh << #16, AC0, AC1
  00010158  5466              mpy     AC2, AC1
  0001015A  10572D            sftl    AC1, #-19
  0001015D  101510            sfts    AC1, #16, AC0
  00010160  104530            sfts    AC0, #-16, AC1
  00010163  109704            sftl    AC1, #4, AC2
  00010166  1E0A00            mpyk    #0Ah, AC0
  00010169  2492              add     AR1, AC2
  0001016B  2602              sub     AC0, AC2
  0001016D  18FF02            and     #0FFh, AC2, AC0
  00010170  C0A1              mov     AC0, *AR5
  00010172  ECA18E            amar    *AR5, XAR0
  00010175  B403              amar    *AR0+
  00010177  50D4              popboth XAR5
  00010179  4804              ret
