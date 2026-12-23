; ============================================================================
; Function: sub_13D96
; Address:  0x00013D96 - 0x00013DE1 (size=75 bytes, chunks=1)
; Callers (1):
;   <- 0x00014005 (sub_13EEE) [Code_Near_Call]
; Callees (1):
;   -> 0x000165CE (sub_165CE) [Code_Near_Call]
; ============================================================================

sub_13D96:
  ; XREF IN: 0x00014005(Code_Near_Call)
  00013D96  5066              psh     T2
  00013D98  5076              psh     T3
  00013D9A  50D5              pshboth XAR5
  00013D9C  20                nop
  00013D9D  50F5              pshboth XAR7
  00013D9F  4EF9              aadd    #-7, SP
  00013DA1  EC01DE            amar    *AR0, XAR5
  00013DA4  904B              mov     XSP, XAR3
  00013DA6  4C05              rpt     #5
  00013DA8  E66300            mov     #0, *AR3+
  00013DAB  EC31FE001924      amar    *(#word_3248), XAR7  ; XREF OUT: 0x00003248:word_3248
  00013DB1  76003078          mov     #30h, T3
  00013DB5  3C06              mov     #0, T2
loc_13DB7:
  ; XREF IN: 0x00013DCB(Code_Near_Jump)
  00013DB7  9048              mov     XSP, XAR0
  00013DB9  A5ED1439          mov     *AR7(#1439h), T1
  00013DBD  2264              mov     T2, T0
  00013DBF  6C0165CE          call    sub_165CE  ; XREF OUT: 0x000165CE:sub_165CE
  00013DC3  4016              add     #1, T2
  00013DC5  126474            cmpu    T2 < T3, TC1
  00013DC8  21                || nop
  00013DC9  B4E3              amar    *AR7+
  00013DCB  0464E9            bcc     loc_13DB7, TC1  ; XREF OUT: 0x00013DB7:loc_13DB7
  00013DCE  904B              mov     XSP, XAR3
  00013DD0  4C05              rpt     #5
  00013DD2  806694            mov     *AR3+, *AR5+
  00013DD5  4E07              aadd    #7, SP
  00013DD7  50F4              popboth XAR7
  00013DD9  50D4              popboth XAR5
  00013DDB  5072              pop     T3
  00013DDD  5062              pop     T2
  00013DDF  4804              ret
