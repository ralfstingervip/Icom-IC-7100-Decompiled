; ============================================================================
; Function: sub_1414E
; Address:  0x0001414E - 0x00014175 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0x0001438E (sub_1432E) [Code_Near_Call]
; Callees (2):
;   -> 0x0001413A (sub_1413A) [Code_Near_Call]
;   -> 0x00016CE1 (sub_16CE1) [Code_Near_Call]
; ============================================================================

sub_1414E:
  ; XREF IN: 0x0001438E(Code_Near_Call)
  0001414E  4EFF              aadd    #-1, SP
  00014150  2249              mov     T0, AR1
  00014152  6399              bcc     loc_1415B, AR1 != #0  ; XREF OUT: 0x0001415B:loc_1415B
  00014154  3C04              mov     #0, T0
  00014156  08FFE1            call    sub_1413A  ; XREF OUT: 0x0001413A:sub_1413A
  00014159  4A16              b       loc_14171  ; XREF OUT: 0x00014171:loc_14171
loc_1415B:
  ; XREF IN: 0x00014152(Code_Near_Jump)
  0001415B  3C14              mov     #1, T0
  0001415D  08FFDA            call    sub_1413A  ; XREF OUT: 0x0001413A:sub_1413A
  00014160  EC318E001924      amar    *(#word_3248), XAR0  ; XREF OUT: 0x00003248:word_3248
  00014166  A531002D05        mov     *(#word_5A0A), T1  ; XREF OUT: 0x00005A0A:word_5A0A
  0001416B  2294              mov     AR1, T0
  0001416D  6C016CE1          call    sub_16CE1  ; XREF OUT: 0x00016CE1:sub_16CE1
loc_14171:
  ; XREF IN: 0x00014159(Code_Near_Jump)
  00014171  4E01              aadd    #1, SP
  00014173  4804              ret
