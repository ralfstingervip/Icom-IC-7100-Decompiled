; ============================================================================
; Function: sub_1384F
; Address:  0x0001384F - 0x000138CF (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0x000138EA (sub_138CF) [Code_Near_Call]
; Callees (3):
;   -> 0x00016523 (sub_16523) [Code_Near_Call]
;   -> 0x000164AF (sub_164AF) [Code_Near_Call]
;   -> 0x000133B3 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_1384F:
  ; XREF IN: 0x000138EA(Code_Near_Call)
  0001384F  4EFF              aadd    #-1, SP
  00013851  6C016523          call    sub_16523  ; XREF OUT: 0x00016523:sub_16523
  00013855  040473            bcc     loc_138CB, T0 == #0  ; XREF OUT: 0x000138CB:loc_138CB
  00013858  A93100456D        mov     *(#word_8ADA), AR1  ; XREF OUT: 0x00008ADA:word_8ADA
  0001385D  041968            bcc     loc_138C8, AR1 != #0  ; XREF OUT: 0x000138C8:loc_138C8
  00013860  FB0000FF          mov     #0FFh, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00013864  9048              mov     XSP, XAR0
  00013866  3C14              mov     #1, T0
  00013868  6C0164AF          call    sub_164AF  ; XREF OUT: 0x000164AF:sub_164AF
  0001386C  A93100456E        mov     *(#word_8ADC), AR1  ; XREF OUT: 0x00008ADC:word_8ADC
  00013871  041946            bcc     loc_138BA, AR1 != #0  ; XREF OUT: 0x000138BA:loc_138BA
  00013874  F00000FF          cmp     IER0 == #255, TC1  ; XREF OUT: 0x00000000:MMR_IER0
  00013878  046450            bcc     loc_138CB, TC1  ; XREF OUT: 0x000138CB:loc_138CB
  0001387B  7600A5A8          mov     #0A5h, AR2
  0001387F  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00013881  12A494            cmpu    AR2 < AR1, TC1
  00013884  21                || nop
  00013885  046424            bcc     loc_138AC, TC1  ; XREF OUT: 0x000138AC:loc_138AC
  00013888  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  0001388A  3D3A              || mov #3, AR2
  0001388C  1294A4            cmpu    AR1 < AR2, TC1
  0001388F  21                || nop
  00013890  046419            bcc     loc_138AC, TC1  ; XREF OUT: 0x000138AC:loc_138AC
  00013893  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00013895  C931003F64        mov     AR1, *(#word_7EC8)  ; XREF OUT: 0x00007EC8:word_7EC8
  0001389A  E6310100456D      mov     #1, *(#word_8ADA)  ; XREF OUT: 0x00008ADA:word_8ADA
  000138A0  6C016523          call    sub_16523  ; XREF OUT: 0x00016523:sub_16523
  000138A4  040424            bcc     loc_138CB, T0 == #0  ; XREF OUT: 0x000138CB:loc_138CB
  000138A7  08FB09            call    sub_133B3  ; XREF OUT: 0x000133B3:sub_133B3
  000138AA  4A1F              b       loc_138CB  ; XREF OUT: 0x000138CB:loc_138CB
loc_138AC:
  ; XREF IN: 0x00013885(Code_Near_Jump), 0x00013890(Code_Near_Jump)
  000138AC  E6310000456D      mov     #0, *(#word_8ADA)  ; XREF OUT: 0x00008ADA:word_8ADA
  000138B2  E6310100456E      mov     #1, *(#word_8ADC)  ; XREF OUT: 0x00008ADC:word_8ADC
  000138B8  4A11              b       loc_138CB  ; XREF OUT: 0x000138CB:loc_138CB
loc_138BA:
  ; XREF IN: 0x00013871(Code_Near_Jump)
  000138BA  F00000FF          cmp     IER0 == #255, TC1  ; XREF OUT: 0x00000000:MMR_IER0
  000138BE  9664              xcc     TC1
  000138C0  E6310000456E      mov     #0, *(#word_8ADC)  ; XREF OUT: 0x00008ADC:word_8ADC
  000138C6  4A03              b       loc_138CB  ; XREF OUT: 0x000138CB:loc_138CB
loc_138C8:
  ; XREF IN: 0x0001385D(Code_Near_Jump)
  000138C8  08FAE8            call    sub_133B3  ; XREF OUT: 0x000133B3:sub_133B3
loc_138CB:
  ; XREF IN: 0x00013855(Code_Near_Jump), 0x00013878(Code_Near_Jump), 0x000138A4(Code_Near_Jump), 0x000138AA(Code_Near_Jump), 0x000138B8(Code_Near_Jump), 0x000138C6(Code_Near_Jump)
  000138CB  4E01              aadd    #1, SP
  000138CD  4804              ret
