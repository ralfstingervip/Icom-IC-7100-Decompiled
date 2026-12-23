; ============================================================================
; Function: sub_11D2F
; Address:  0x00011D2F - 0x00011E14 (size=229 bytes, chunks=1)
; Callers (1):
;   <- 0x00015BAE (sub_15A70) [Code_Near_Call]
; Callees (3):
;   -> 0x00011C37 (sub_11C37) [Code_Near_Call]
;   -> 0x00011C50 (sub_11C50) [Code_Near_Call]
;   -> 0x000116EC (sub_116EC) [Code_Near_Call]
; ============================================================================

sub_11D2F:
  ; XREF IN: 0x00015BAE(Code_Near_Call)
  00011D2F  50D5              pshboth XAR5
  00011D31  50E5              pshboth XAR6
  00011D33  4EFF              aadd    #-1, SP
  00011D35  AA310047A1        mov     *(#word_8F42), AR2  ; XREF OUT: 0x00008F42:word_8F42
  00011D3A  EC02A8            btst    @1, AR2, TC1
  00011D3D  6D7400C6          bcc     loc_11E07, !TC1  ; XREF OUT: 0x00011E07:loc_11E07
  00011D41  A9310047A2        mov     *(#word_8F44), AR1  ; XREF OUT: 0x00008F44:word_8F44
  00011D46  EC0098            btst    @0, AR1, TC1
  00011D49  046424            bcc     loc_11D70, TC1  ; XREF OUT: 0x00011D70:loc_11D70
  00011D4C  EC00A8            btst    @0, AR2, TC1
  00011D4F  6D7400AD          bcc     loc_11E00, !TC1  ; XREF OUT: 0x00011E00:loc_11E00
  00011D53  08FEE1            call    sub_11C37  ; XREF OUT: 0x00011C37:sub_11C37
  00011D56  EC31BE005194      amar    *(#word_A328), XAR3  ; XREF OUT: 0x0000A328:word_A328
  00011D5C  EC31AE0045D7      amar    *(#word_8BAE), XAR2  ; XREF OUT: 0x00008BAE:word_8BAE
  00011D62  4C28              rpt     #28h
  00011D64  806514            mov     *AR3+, *AR2+
  00011D67  E63168004727      mov     #68h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
  00011D6D  060090            b       loc_11E00  ; XREF OUT: 0x00011E00:loc_11E00
loc_11D70:
  ; XREF IN: 0x00011D49(Code_Near_Jump)
  00011D70  EC0092            bclr    @0, AR1
  00011D73  C9310047A2        mov     AR1, *(#word_8F44)  ; XREF OUT: 0x00008F44:word_8F44
  00011D78  EC0298            btst    @1, AR1, TC1
  00011D7B  61E4              bcc     loc_11D80, TC1  ; XREF OUT: 0x00011D80:loc_11D80
  00011D7D  08FED0            call    sub_11C50  ; XREF OUT: 0x00011C50:sub_11C50
loc_11D80:
  ; XREF IN: 0x00011D7B(Code_Near_Jump)
  00011D80  EC31AE0045AE      amar    *(#word_8B5C), XAR2  ; XREF OUT: 0x00008B5C:word_8B5C
  00011D86  EC41BE            amar    *AR2, XAR3
  00011D89  1429B4            aadd    #29h, AR3
  00011D8C  EC41CE            amar    *AR2, XAR4
  00011D8F  4D28              || rpt #28h
  00011D91  808594            mov     *AR4+, *AR3+
  00011D94  1452A4            aadd    #52h, AR2
  00011D97  EC41DE            amar    *AR2, XAR5
  00011D9A  ECA1BE            amar    *AR5, XAR3
  00011D9D  ECA18E            amar    *AR5, XAR0
  00011DA0  1429B6            asub    #29h, AR3
  00011DA3  142986            asub    #29h, AR0
  00011DA6  EC61EE            amar    *AR3, XAR6
  00011DA9  08F940            call    sub_116EC  ; XREF OUT: 0x000116EC:sub_116EC
  00011DAC  3C19              mov     #1, AR1
  00011DAE  124090            cmp     T0 == AR1, TC1
  00011DB1  21                || nop
  00011DB2  046429            bcc     loc_11DDE, TC1  ; XREF OUT: 0x00011DDE:loc_11DDE
  00011DB5  ECA1AE            amar    *AR5, XAR2
  00011DB8  ECC1BE            amar    *AR6, XAR3
  00011DBB  4D28              || rpt #28h
  00011DBD  806514            mov     *AR3+, *AR2+
  00011DC0  E63101004742      mov     #1, *(#word_8E84)  ; XREF OUT: 0x00008E84:word_8E84
  00011DC6  DC31100047A2      btst    #1, *(#word_8F44), TC1  ; XREF OUT: 0x00008F44:word_8F44
  00011DCC  9674              xcc     !TC1
  00011DCE  E63164004727      mov     #64h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
  00011DD4  9664              xcc     TC1
  00011DD6  E63165004727      mov     #65h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
  00011DDC  4A22              b       loc_11E00  ; XREF OUT: 0x00011E00:loc_11E00
loc_11DDE:
  ; XREF IN: 0x00011DB2(Code_Near_Jump)
  00011DDE  DC31100047A2      btst    #1, *(#word_8F44), TC1  ; XREF OUT: 0x00008F44:word_8F44
  00011DE4  046413            bcc     loc_11DFA, TC1  ; XREF OUT: 0x00011DFA:loc_11DFA
  00011DE7  ECA1AE            amar    *AR5, XAR2
  00011DEA  ECC1BE            amar    *AR6, XAR3
  00011DED  4D28              || rpt #28h
  00011DEF  806514            mov     *AR3+, *AR2+
  00011DF2  E63167004727      mov     #67h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
  00011DF8  4A06              b       loc_11E00  ; XREF OUT: 0x00011E00:loc_11E00
loc_11DFA:
  ; XREF IN: 0x00011DE4(Code_Near_Jump)
  00011DFA  E63100004727      mov     #0, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
loc_11E00:
  ; XREF IN: 0x00011D4F(Code_Near_Jump), 0x00011D6D(Code_Near_Jump), 0x00011DDC(Code_Near_Jump), 0x00011DF8(Code_Near_Jump)
  00011E00  F431FFFE0047A1    and     #0FFFEh, *(#word_8F42)  ; XREF OUT: 0x00008F42:word_8F42
loc_11E07:
  ; XREF IN: 0x00011D3D(Code_Near_Jump)
  00011E07  A431004727        mov     *(#word_8E4E), T0  ; XREF OUT: 0x00008E4E:word_8E4E
  00011E0C  4E01              aadd    #1, SP
  00011E0E  50E4              popboth XAR6
  00011E10  50D4              popboth XAR5
  00011E12  4804              ret
