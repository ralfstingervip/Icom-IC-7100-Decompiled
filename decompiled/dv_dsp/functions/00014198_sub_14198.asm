; ============================================================================
; Function: sub_14198
; Address:  0x00014198 - 0x00014201 (size=105 bytes, chunks=1)
; Callers (2):
;   <- 0x00015990 (sub_157E1) [Code_Near_Call]
;   <- 0x000159C3 (sub_157E1) [Code_Near_Call]
; Callees (1):
;   -> 0x000165CE (sub_165CE) [Code_Near_Call]
; ============================================================================

sub_14198:
  ; XREF IN: 0x00015990(Code_Near_Call), 0x000159C3(Code_Near_Call)
  00014198  5066              psh     T2
  0001419A  5076              psh     T3
  0001419C  50D5              pshboth XAR5
  0001419E  50F5              pshboth XAR7
  000141A0  4EFF              aadd    #-1, SP
  000141A2  160059            mov     #5, BRC0
  000141A5  EC31DE001924      amar    *(#word_3248), XAR5  ; XREF OUT: 0x00003248:word_3248
  000141AB  ECA1BE            amar    *AR5, XAR3
  000141AE  4B85              || rptblocal loc_141B5  ; XREF OUT: 0x000141B5:loc_141B5
  000141B0  E66D0014CC        mov     #0, *AR3(#14CCh)
loc_141B5:
  ; XREF IN: 0x000141AE(Data_Informational)
  000141B5  B463              amar    *AR3+
  000141B7  ECA1FE            amar    *AR5, XAR7
  000141BA  B4EF14CC          amar    *+AR7(#14CCh)
  000141BE  76003078          mov     #30h, T3
  000141C2  3C06              mov     #0, T2
loc_141C4:
  ; XREF IN: 0x000141EF(Code_Near_Jump)
  000141C4  DF3105002CFE      mov     uns(*(#word_59FC)), AC0  ; XREF OUT: 0x000059FC:word_59FC
  000141CA  104504            sfts    AC0, #4, AC1
  000141CD  104305            add     AC0 << #5, AC1
  000141D0  7DFFFF06          and     #0FFFFh, T2, AC0
  000141D4  2401              add     AC0, AC1
  000141D6  90D0              mov     XAR5, AC0
  000141D8  2410              add     AC1, AC0
  000141DA  900B              mov     AC0, XAR3
  000141DC  ECE18E            amar    *AR7, XAR0
  000141DF  2364              || mov T2, T0
  000141E1  A56D12E9          mov     *AR3(#12E9h), T1
  000141E5  6C0165CE          call    sub_165CE  ; XREF OUT: 0x000165CE:sub_165CE
  000141E9  4016              add     #1, T2
  000141EB  126474            cmpu    T2 < T3, TC1
  000141EE  21                || nop
  000141EF  0464D2            bcc     loc_141C4, TC1  ; XREF OUT: 0x000141C4:loc_141C4
  000141F2  ECE18E            amar    *AR7, XAR0
  000141F5  4E01              aadd    #1, SP
  000141F7  50F4              popboth XAR7
  000141F9  50D4              popboth XAR5
  000141FB  5072              pop     T3
  000141FD  5062              pop     T2
  000141FF  4804              ret
