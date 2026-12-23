; ============================================================================
; Function: sub_24152
; Address:  0x00024152 - 0x000241A1 (size=79 bytes, chunks=1)
; Callers (31):
;   <- 0x0002003B (sub_20000) [Code_Near_Call]
;   <- 0x00020413 (sub_2036D) [Code_Near_Call]
;   <- 0x0002059C (sub_20500) [Code_Near_Call]
;   <- 0x00020773 (sub_20500) [Code_Near_Call]
;   <- 0x00020913 (sub_20500) [Code_Near_Call]
;   <- 0x00020958 (sub_20500) [Code_Near_Call]
;   <- 0x000219BA (sub_21995) [Code_Near_Call]
;   <- 0x00021A6A (sub_219F2) [Code_Near_Call]
;   <- 0x00021BA1 (sub_21B63) [Code_Near_Call]
;   <- 0x000223D6 (sub_2236C) [Code_Near_Call]
;   <- 0x00022585 (sub_223F0) [Code_Near_Call]
;   <- 0x00022780 (sub_223F0) [Code_Near_Call]
;   <- 0x00023218 (sub_231C1) [Code_Near_Call]
;   <- 0x00023514 (sub_234A7) [Code_Near_Call]
;   <- 0x000235F1 (sub_23560) [Code_Near_Call]
;   <- 0x000236EC (sub_23560) [Code_Near_Call]
;   <- 0x000239E0 (sub_238E0) [Code_Near_Call]
;   <- 0x000242B5 (sub_24241) [Code_Near_Call]
;   <- 0x000242CB (sub_24241) [Code_Near_Call]
;   <- 0x000242EF (sub_24241) [Code_Near_Call]
;   <- 0x00024452 (sub_243B8) [Code_Near_Call]
;   <- 0x00024A2B (sub_249EC) [Code_Near_Call]
;   <- 0x0002528E (sub_2525B) [Code_Near_Call]
;   <- 0x0002563F (sub_25629) [Code_Near_Call]
;   <- 0x00025688 (sub_25662) [Code_Near_Call]
;   <- 0x00026186 (sub_2613C) [Code_Near_Call]
;   <- 0x000264CD (sub_263DC) [Code_Near_Call]
;   <- 0x00026DF4 (sub_26DCF) [Code_Near_Call]
;   <- 0x00027A4C (sub_279B2) [Code_Near_Call]
;   <- 0x00028AC9 (sub_28A00) [Code_Near_Call]
;   <- 0x00029888 (sub_29717) [Code_Near_Call]
; ============================================================================

sub_24152:
  ; XREF IN: 0x0002003B(Code_Near_Call), 0x00020413(Code_Near_Call), 0x0002059C(Code_Near_Call), 0x00020773(Code_Near_Call), 0x00020913(Code_Near_Call), 0x00020958(Code_Near_Call), 0x000219BA(Code_Near_Call), 0x00021A6A(Code_Near_Call), ... (+23)
  00024152  4EFF              aadd    #-1, SP
  00024154  2252              mov     T1, AC2
  00024156  104530            sfts    AC0, #-16, AC1
  00024159  4793              || bset SATD
  0002415B  2C21              xor     AC2, AC1
  0002415D  3222              abs     AC2
  0002415F  3200              abs     AC0
  00024161  C200              mov     AC2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00024163  11A510            || sfts AC2, #16
  00024166  120420            cmp     AC0 < AC2, TC1
  00024169  10053F            sfts    AC0, #-1
  0002416C  9EF4              xccpart !TC1
  0002416E  4014              add     #1, T0
  00024170  9EF4              xccpart !TC1
  00024172  10053F            sfts    AC0, #-1
  00024175  4782              || bclr SXMD
  00024177  4C0F              rpt     #0Fh
  00024179  DE0003            subc    IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0002417C  4683              bset    SXMD
  0002417E  3400              neg     AC0
  00024180  9EA1              xccpart AC1 < #0
  00024182  C000              mov     AC0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00024184  3D05              || mov #0, T1
  00024186  B000              mov     IER0 << #16, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00024188  100910            mant    AC0, AC0
  0002418B  9F90              xccpart AC0 != #0
  0002418D  2241              mov     T0, AC1
  0002418F  2681              sub     AR0, AC1
  00024191  2451              add     T1, AC1
  00024193  4504              || mov hi(AC0), T0
  00024195  C121              mov     AC1, *AR1
  00024197  4792              || bclr SATD
  00024199  C421              mov     T0, *AR1
  0002419B  9E84              xccpart T0 == #0
  0002419D  4E01              aadd    #1, SP
  0002419F  4804              ret
