; ============================================================================
; Function: sub_12D5C
; Address:  0x00012D5C - 0x00012DCC (size=112 bytes, chunks=1)
; Callers (1):
;   <- 0x00014D9F (sub_14CF8) [Code_Near_Call]
; Callees (3):
;   -> 0x000126D3 (sub_126D3) [Code_Near_Call]
;   -> 0x00011F4C (sub_11F4C) [Code_Near_Call]
;   -> 0x0000A654 (sub_A654) [Code_Near_Call]
; ============================================================================

sub_12D5C:
  ; XREF IN: 0x00014D9F(Code_Near_Call)
  00012D5C  50D5              pshboth XAR5
  00012D5E  50F5              pshboth XAR7
  00012D60  20                nop
  00012D61  4EF9              aadd    #-7, SP
  00012D63  2240              mov     T0, AC0
  00012D65  EC01FE            amar    *AR0, XAR7
  00012D68  11053D            || sfts AC0, #-3
  00012D6B  C000              mov     AC0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00012D6D  9049              mov     XSP, XAR1
  00012D6F  3C15              mov     #1, T1
  00012D71  EC31DE018000      amar    *(#word_30000), XAR5  ; XREF OUT: 0x00030000:word_30000
  00012D77  EC318E0052FA      amar    *(#word_A5F4), XAR0  ; XREF OUT: 0x0000A5F4:word_A5F4
  00012D7D  ECA1AE            amar    *AR5, XAR2
  00012D80  2304              || mov AC0, T0
  00012D82  B44F01F0          amar    *+AR2(#1F0h)
  00012D86  08F94A            call    sub_126D3  ; XREF OUT: 0x000126D3:sub_126D3
  00012D89  A531004A0E        mov     *(#word_941C), T1  ; XREF OUT: 0x0000941C:word_941C
  00012D8E  F9000308          mov     IER0 << #3, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00012D92  2204              mov     AC0, T0
  00012D94  08F1B5            call    sub_11F4C  ; XREF OUT: 0x00011F4C:sub_11F4C
  00012D97  904B              mov     XSP, XAR3
  00012D99  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00012D9B  170059            || mov #5, BRC0
  00012D9E  B463              amar    *AR3+
  00012DA0  4B82              || rptblocal loc_12DA4  ; XREF OUT: 0x00012DA4:loc_12DA4
  00012DA2  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
loc_12DA4:
  ; XREF IN: 0x00012DA0(Data_Informational)
  00012DA4  C963              mov     AR1, *AR3+
  00012DA6  ECA1BE            amar    *AR5, XAR3
  00012DA9  9048              mov     XSP, XAR0
  00012DAB  ECE1AE            amar    *AR7, XAR2
  00012DAE  EC319E004F4A      amar    *(#word_9E94), XAR1  ; XREF OUT: 0x00009E94:word_9E94
  00012DB4  76008458          mov     #84h, T1
  00012DB8  B46F00EC          amar    *+AR3(#0ECh)
  00012DBC  B403              amar    *AR0+
  00012DBE  3D64              || mov #6, T0
  00012DC0  6C00A654          call    sub_A654  ; XREF OUT: 0x0000A654:sub_A654
  00012DC4  4E07              aadd    #7, SP
  00012DC6  50F4              popboth XAR7
  00012DC8  50D4              popboth XAR5
  00012DCA  4804              ret
