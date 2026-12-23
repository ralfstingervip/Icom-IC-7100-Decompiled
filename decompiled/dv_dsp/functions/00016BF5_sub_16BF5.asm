; ============================================================================
; Function: sub_16BF5
; Address:  0x00016BF5 - 0x00016C16 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0x00016C37 (sub_16C1E) [Code_Near_Call]
; Callees (1):
;   -> 0x00016B6E (sub_16B6E) [Code_Near_Call]
; ============================================================================

sub_16BF5:
  ; XREF IN: 0x00016C37(Code_Near_Call)
  00016BF5  4EFF              aadd    #-1, SP
  00016BF7  EC31BE004A3C      amar    *(#dword_9478), XAR3  ; XREF OUT: 0x00009478:dword_9478
  00016BFD  4C03              rpt     #3
  00016BFF  E66300            mov     #0, *AR3+
  00016C02  EC31BE005325      amar    *(#word_A64A), XAR3  ; XREF OUT: 0x0000A64A:word_A64A
  00016C08  A96B              mov     *AR3(T0), AR1
  00016C0A  C931004A3E        mov     AR1, *(#word_947C)  ; XREF OUT: 0x0000947C:word_947C
  00016C0F  08FF5C            call    sub_16B6E  ; XREF OUT: 0x00016B6E:sub_16B6E
  00016C12  4E01              aadd    #1, SP
  00016C14  4804              ret
