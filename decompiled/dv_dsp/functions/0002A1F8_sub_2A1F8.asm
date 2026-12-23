; ============================================================================
; Function: sub_2A1F8
; Address:  0x0002A1F8 - 0x0002A24D (size=85 bytes, chunks=1)
; Callers (2):
;   <- 0x00024722 (sub_24674) [Code_Near_Call]
;   <- 0x0002A2A6 (sub_2A24D) [Code_Near_Call]
; Callees (3):
;   -> 0x0002A187 (sub_2A187) [Code_Near_Call]
;   -> 0x00025D49 (sub_25D49) [Code_Near_Call]
;   -> 0x0002818E (sub_2818E) [Code_Near_Call]
; ============================================================================

sub_2A1F8:
  ; XREF IN: 0x00024722(Code_Near_Call), 0x0002A2A6(Code_Near_Call)
  0002A1F8  3867              psh     T2, T3
  0002A1FA  50E5              pshboth XAR6
  0002A1FC  50F5              pshboth XAR7
  0002A1FE  4EFF              aadd    #-1, SP
  0002A200  A610              mov     AC0L, T2  ; XREF OUT: 0x00000010:MMR_AC0L
  0002A202  235E              || mov T1, AR6
  0002A204  22C5              mov     AR4, T1
  0002A206  3D10              || mov #1, AC0
  0002A208  EC01FE            amar    *AR0, XAR7
  0002A20B  5D09              || sfts AC0, T2
  0002A20D  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A20F  2307              || mov AC0, T3
  0002A211  ED0C8F            mov     dbl(ST0), XAR0  ; XREF OUT: 0x0000000C:dword_C
  0002A214  2274              mov     T3, T0
  0002A216  08FF6E            call    sub_2A187  ; XREF OUT: 0x0002A187:sub_2A187
  0002A219  2265              mov     T2, T1
  0002A21B  ED0C8F            mov     dbl(ST0), XAR0  ; XREF OUT: 0x0000000C:dword_C
  0002A21E  D6004E            add     IER0, AR6, T0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A221  A912              mov     AC0H, AR1  ; XREF OUT: 0x00000012:MMR_AC0H
  0002A223  6C025D49          call    sub_25D49  ; XREF OUT: 0x00025D49:sub_25D49
  0002A227  90F0              mov     XAR7, AC0
  0002A229  2346              || mov T0, T2
  0002A22B  040011            bcc     loc_2A241, AC0 == #0  ; XREF OUT: 0x0002A241:loc_2A241
  0002A22E  2374              || mov T3, T0
  0002A230  ECE18E            amar    *AR7, XAR0
  0002A233  5160              || sftl T2, #1
  0002A235  4444              sfts    T0, #-1
  0002A237  D61244            add     AC0H, T0  ; XREF OUT: 0x00000012:MMR_AC0H
  0002A23A  ED0C9F            mov     dbl(ST0), XAR1  ; XREF OUT: 0x0000000C:dword_C
  0002A23D  6C02818E          call    sub_2818E  ; XREF OUT: 0x0002818E:sub_2818E
loc_2A241:
  ; XREF IN: 0x0002A22B(Code_Near_Jump)
  0002A241  2264              mov     T2, T0
  0002A243  4E01              aadd    #1, SP
  0002A245  50F4              popboth XAR7
  0002A247  50E4              popboth XAR6
  0002A249  3A67              pop     T2, T3
  0002A24B  4804              ret
