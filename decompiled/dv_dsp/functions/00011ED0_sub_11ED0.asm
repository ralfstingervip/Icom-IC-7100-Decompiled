; ============================================================================
; Function: sub_11ED0
; Address:  0x00011ED0 - 0x00011F27 (size=87 bytes, chunks=1)
; Callers (1):
;   <- 0x000163B4 (sub_1638A) [Code_Near_Call]
; Callees (1):
;   -> 0x00011E9A (sub_11E9A) [Code_Near_Call]
; ============================================================================

sub_11ED0:
  ; XREF IN: 0x000163B4(Code_Near_Call)
  00011ED0  4EFF              aadd    #-1, SP
  00011ED2  FB3102780047AE    mov     #278h, *(#word_8F5C)  ; XREF OUT: 0x00008F5C:word_8F5C
  00011ED9  E631010047AF      mov     #1, *(#word_8F5E)  ; XREF OUT: 0x00008F5E:word_8F5E
  00011EDF  E631030047B0      mov     #3, *(#word_8F60)  ; XREF OUT: 0x00008F60:word_8F60
  00011EE5  E631050047B1      mov     #5, *(#word_8F62)  ; XREF OUT: 0x00008F62:word_8F62
  00011EEB  E631020047B2      mov     #2, *(#word_8F64)  ; XREF OUT: 0x00008F64:word_8F64
  00011EF1  EC31BE004572      amar    *(#word_8AE4), XAR3  ; XREF OUT: 0x00008AE4:word_8AE4
  00011EF7  4C3B              rpt     #3Bh
  00011EF9  E66300            mov     #0, *AR3+
  00011EFC  EC318E0051BD      amar    *(#word_A37A), XAR0  ; XREF OUT: 0x0000A37A:word_A37A
  00011F02  08FF95            call    sub_11E9A  ; XREF OUT: 0x00011E9A:sub_11E9A
  00011F05  FB3100FF0045AD    mov     #0FFh, *(#word_8B5A)  ; XREF OUT: 0x00008B5A:word_8B5A
  00011F0C  EC31BE0045AE      amar    *(#word_8B5C), XAR3  ; XREF OUT: 0x00008B5C:word_8B5C
  00011F12  0C0187            rpt     #187h
  00011F15  E66300            mov     #0, *AR3+
  00011F18  EC31BE004745      amar    *(#word_8E8A), XAR3  ; XREF OUT: 0x00008E8A:word_8E8A
  00011F1E  4C59              rpt     #59h
  00011F20  E66300            mov     #0, *AR3+
  00011F23  4E01              aadd    #1, SP
  00011F25  4804              ret
