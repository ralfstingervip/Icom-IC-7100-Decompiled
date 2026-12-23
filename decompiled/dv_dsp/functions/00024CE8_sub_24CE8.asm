; ============================================================================
; Function: sub_24CE8
; Address:  0x00024CE8 - 0x00024D41 (size=89 bytes, chunks=1)
; Callers (1):
;   <- 0x00016CC8 (sub_16CBF) [Code_Near_Call]
; Callees (2):
;   -> 0x00024BF4 (sub_24BF4) [Code_Near_Call]
;   -> 0x000298B1 (sub_298B1) [Code_Near_Call]
; ============================================================================

sub_24CE8:
  ; XREF IN: 0x00016CC8(Code_Near_Call)
  00024CE8  3876              psh     T3, T2
  00024CEA  50D5              pshboth XAR5
  00024CEC  50F5              pshboth XAR7
  00024CEE  760054A8          mov     #54h, AR2
  00024CF2  23A6              || mov AR2, T2
  00024CF4  EC61DE            amar    *AR3, XAR5
  00024CF7  13A440            || cmp AR2 < T0, TC1
  00024CFA  4EFF              aadd    #-1, SP
  00024CFC  EC01FE            amar    *AR0, XAR7
  00024CFF  2357              || mov T1, T3
  00024D01  65E4              bcc     loc_24D0E, TC1  ; XREF OUT: 0x00024D0E:loc_24D0E
  00024D03  76004CA8          mov     #4Ch, AR2
  00024D07  A04098            mov     mmap(@T0), AC0  ; XREF OUT: 0x00000040:MMR_T0
  00024D0A  4A04              b       loc_24D12  ; XREF OUT: 0x00024D12:loc_24D12
  00024D0C  2FA0              || max AR2, AC0
loc_24D0E:
  ; XREF IN: 0x00024D01(Code_Near_Jump)
  00024D0E  76005408          mov     #54h, AC0
loc_24D12:
  ; XREF IN: 0x00024D0A(Code_Near_Jump)
  00024D12  2204              mov     AC0, T0
  00024D14  227A              mov     T3, AR2
  00024D16  ECA18E            amar    *AR5, XAR0
  00024D19  2365              || mov T2, T1
  00024D1B  08FED6            call    sub_24BF4  ; XREF OUT: 0x00024BF4:sub_24BF4
  00024D1E  EC0078            btst    @0, T3, TC1
  00024D21  3C06              mov     #0, T2
  00024D23  9EF4              xccpart !TC1
  00024D25  6774              bcc     loc_24D35, !TC1  ; XREF OUT: 0x00024D35:loc_24D35
  00024D27  ECE18E            amar    *AR7, XAR0
  00024D2A  ECA19E            amar    *AR5, XAR1
  00024D2D  2364              || mov T2, T0
  00024D2F  6C0298B1          call    sub_298B1  ; XREF OUT: 0x000298B1:sub_298B1
  00024D33  2246              mov     T0, T2
loc_24D35:
  ; XREF IN: 0x00024D25(Code_Near_Jump)
  00024D35  4E01              aadd    #1, SP
  00024D37  2264              mov     T2, T0
  00024D39  50F4              popboth XAR7
  00024D3B  50D4              popboth XAR5
  00024D3D  3A76              pop     T3, T2
  00024D3F  4804              ret
