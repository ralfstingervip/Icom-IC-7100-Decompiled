; ============================================================================
; Function: sub_14A30
; Address:  0x00014A30 - 0x00014AC5 (size=149 bytes, chunks=1)
; Callers (1):
;   <- 0x00016403 (sub_1638A) [Code_Near_Call]
; Callees (1):
;   -> 0x00013B60 (sub_13B60) [Code_Near_Call]
; ============================================================================

sub_14A30:
  ; XREF IN: 0x00016403(Code_Near_Call)
  00014A30  4EFF              aadd    #-1, SP
  00014A32  46B3              bset    INTM
  00014A34  20                nop
  00014A35  20                nop
  00014A36  20                nop
  00014A37  20                nop
  00014A38  20                nop
  00014A39  A93100191E        mov     *(#word_323C), AR1  ; XREF OUT: 0x0000323C:word_323C
  00014A3E  E6310000191E      mov     #0, *(#word_323C)  ; XREF OUT: 0x0000323C:word_323C
  00014A44  46B2              bclr    INTM
  00014A46  040978            bcc     loc_14AC1, AR1 == #0  ; XREF OUT: 0x00014AC1:loc_14AC1
  00014A49  ED3118001920      mov     dbl(*(#dword_3240)), AC1  ; XREF OUT: 0x00003240:dword_3240
  00014A4F  04111A            bcc     loc_14A6C, AC1 != #0  ; XREF OUT: 0x00014A6C:loc_14A6C
  00014A52  AA31004A2A        mov     *(#word_9454), AR2  ; XREF OUT: 0x00009454:word_9454
  00014A57  041A3A            bcc     loc_14A94, AR2 != #0  ; XREF OUT: 0x00014A94:loc_14A94
  00014A5A  E63100004A29      mov     #0, *(#word_9452)  ; XREF OUT: 0x00009452:word_9452
  00014A60  ED3118001922      mov     dbl(*(#dword_3244)), AC1  ; XREF OUT: 0x00003244:dword_3244
  00014A66  041134            bcc     loc_14A9D, AC1 != #0  ; XREF OUT: 0x00014A9D:loc_14A9D
  00014A69  060055            b       loc_14AC1  ; XREF OUT: 0x00014AC1:loc_14AC1
loc_14A6C:
  ; XREF IN: 0x00014A4F(Code_Near_Jump)
  00014A6C  7DFFFF29          and     #0FFFFh, AR1, AC2
  00014A70  1A0001            or      #0, AC1, AC0
  00014A73  2620              sub     AC2, AC0
  00014A75  121404            cmpu    AC1 < AC0, TC1
  00014A78  046411            bcc     loc_14A8C, TC1  ; XREF OUT: 0x00014A8C:loc_14A8C
  00014A7B  EB3108001920      mov     AC0, dbl(*(#dword_3240))  ; XREF OUT: 0x00003240:dword_3240
  00014A81  ED3118001922      mov     dbl(*(#dword_3244)), AC1  ; XREF OUT: 0x00003244:dword_3244
  00014A87  041113            bcc     loc_14A9D, AC1 != #0  ; XREF OUT: 0x00014A9D:loc_14A9D
  00014A8A  4A35              b       loc_14AC1  ; XREF OUT: 0x00014AC1:loc_14AC1
loc_14A8C:
  ; XREF IN: 0x00014A78(Code_Near_Jump)
  00014A8C  3C00              mov     #0, AC0
  00014A8E  EB3108001920      mov     AC0, dbl(*(#dword_3240))  ; XREF OUT: 0x00003240:dword_3240
loc_14A94:
  ; XREF IN: 0x00014A57(Code_Near_Jump)
  00014A94  ED3118001922      mov     dbl(*(#dword_3244)), AC1  ; XREF OUT: 0x00003244:dword_3244
  00014A9A  040124            bcc     loc_14AC1, AC1 == #0  ; XREF OUT: 0x00014AC1:loc_14AC1
loc_14A9D:
  ; XREF IN: 0x00014A66(Code_Near_Jump), 0x00014A87(Code_Near_Jump)
  00014A9D  7DFFFF29          and     #0FFFFh, AR1, AC2
  00014AA1  1A0001            or      #0, AC1, AC0
  00014AA4  2620              sub     AC2, AC0
  00014AA6  121404            cmpu    AC1 < AC0, TC1
  00014AA9  6564              bcc     loc_14AB5, TC1  ; XREF OUT: 0x00014AB5:loc_14AB5
  00014AAB  EB3108001922      mov     AC0, dbl(*(#dword_3244))  ; XREF OUT: 0x00003244:dword_3244
  00014AB1  6500              bcc     loc_14ABD, AC0 == #0  ; XREF OUT: 0x00014ABD:loc_14ABD
  00014AB3  4A0C              b       loc_14AC1  ; XREF OUT: 0x00014AC1:loc_14AC1
loc_14AB5:
  ; XREF IN: 0x00014AA9(Code_Near_Jump)
  00014AB5  3C00              mov     #0, AC0
  00014AB7  EB3108001922      mov     AC0, dbl(*(#dword_3244))  ; XREF OUT: 0x00003244:dword_3244
loc_14ABD:
  ; XREF IN: 0x00014AB1(Code_Near_Jump)
  00014ABD  6C013B60          call    sub_13B60  ; XREF OUT: 0x00013B60:sub_13B60
loc_14AC1:
  ; XREF IN: 0x00014A46(Code_Near_Jump), 0x00014A69(Code_Near_Jump), 0x00014A8A(Code_Near_Jump), 0x00014A9A(Code_Near_Jump), 0x00014AB3(Code_Near_Jump)
  00014AC1  4E01              aadd    #1, SP
  00014AC3  4804              ret
