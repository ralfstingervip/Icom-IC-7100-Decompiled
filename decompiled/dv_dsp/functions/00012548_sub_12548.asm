; ============================================================================
; Function: sub_12548
; Address:  0x00012548 - 0x000125E0 (size=152 bytes, chunks=1)
; Callers (1):
;   <- 0x00013534 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_12548:
  ; XREF IN: 0x00013534(Code_Near_Call)
  00012548  46B3              bset    INTM
  0001254A  20                nop
  0001254B  20                nop
  0001254C  20                nop
  0001254D  20                nop
  0001254E  20                nop
  0001254F  A9511C0A          mov     port(#1C0Ah), AR1
  00012553  EC1892            bclr    @0Ch, AR1
  00012556  C9511C0A          mov     AR1, port(#1C0Ah)
  0001255A  46B2              bclr    INTM
  0001255C  7600D4A8          mov     #0D4h, AR2
  00012560  A931018B65        mov     *(#word_316CA), AR1  ; XREF OUT: 0x000316CA:word_316CA
  00012565  1294A4            cmpu    AR1 < AR2, TC1
  00012568  21                || nop
  00012569  3C09              mov     #0, AR1
  0001256B  9EF4              xccpart !TC1
  0001256D  7DFFFF09          and     #0FFFFh, AR1, AC0
  00012571  1A0010            or      #0, AC0, AC1
  00012574  104301            add     AC0 << #1, AC1
  00012577  7A00010A          mov     #1 << #16, AC0
  0001257B  7E838E00          or      #838Eh, AC0, AC0
  0001257F  2410              add     AC1, AC0
  00012581  170029            || mov #2, BRC0
  00012584  900B              mov     AC0, XAR3
  00012586  4B8A              || rptblocal loc_12592  ; XREF OUT: 0x00012592:loc_12592
  00012588  A003              mov     *AR0+, AC0
  0001258A  100708            sftl    AC0, #8
  0001258D  DF03A3            mov     uns(low_byte(*AR0+)), AR2
  00012590  2A0A              or      AC0, AR2
loc_12592:
  ; XREF IN: 0x00012586(Data_Informational)
  00012592  CA63              mov     AR2, *AR3+
  00012594  7600D4A8          mov     #0D4h, AR2
  00012598  4019              add     #1, AR1
  0001259A  1294A4            cmpu    AR1 < AR2, TC1
  0001259D  21                || nop
  0001259E  3C09              mov     #0, AR1
  000125A0  9EF4              xccpart !TC1
  000125A2  AA31018B66        mov     *(#word_316CC), AR2  ; XREF OUT: 0x000316CC:word_316CC
  000125A7  12A494            cmpu    AR2 < AR1, TC1
  000125AA  21                || nop
  000125AB  046419            bcc     loc_125C7, TC1  ; XREF OUT: 0x000125C7:loc_125C7
  000125AE  1298A4            cmpu    AR1 >= AR2, TC1
  000125B1  21                || nop
  000125B2  046424            bcc     loc_125D9, TC1  ; XREF OUT: 0x000125D9:loc_125D9
  000125B5  229B              mov     AR1, AR3
  000125B7  26AB              sub     AR2, AR3
  000125B9  7B00D4AB          add     #0D4h, AR3, AR2
  000125BD  3C2B              mov     #2, AR3
  000125BF  12A8B4            cmpu    AR2 >= AR3, TC1
  000125C2  21                || nop
  000125C3  6764              bcc     loc_125D3, TC1  ; XREF OUT: 0x000125D3:loc_125D3
  000125C5  4A12              b       loc_125D9  ; XREF OUT: 0x000125D9:loc_125D9
loc_125C7:
  ; XREF IN: 0x000125AB(Code_Near_Jump)
  000125C7  229B              mov     AR1, AR3
  000125C9  3C2A              mov     #2, AR2
  000125CB  27AB              || sub AR2, AR3
  000125CD  12B4A4            cmpu    AR3 < AR2, TC1
  000125D0  21                || nop
  000125D1  6364              bcc     loc_125D9, TC1  ; XREF OUT: 0x000125D9:loc_125D9
loc_125D3:
  ; XREF IN: 0x000125C3(Code_Near_Jump)
  000125D3  E63101018B64      mov     #1, *(#word_316C8)  ; XREF OUT: 0x000316C8:word_316C8
loc_125D9:
  ; XREF IN: 0x000125B2(Code_Near_Jump), 0x000125C5(Code_Near_Jump), 0x000125D1(Code_Near_Jump)
  000125D9  C931018B65        mov     AR1, *(#word_316CA)  ; XREF OUT: 0x000316CA:word_316CA
  000125DE  4804              ret
