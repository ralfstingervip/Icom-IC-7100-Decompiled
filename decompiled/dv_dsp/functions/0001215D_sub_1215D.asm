; ============================================================================
; Function: sub_1215D
; Address:  0x0001215D - 0x0001219D (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0x00014C18 (sub_14B17) [Code_Near_Call]
; Callees (1):
;   -> 0x00013B17 (sub_13B17) [Code_Near_Call]
; ============================================================================

sub_1215D:
  ; XREF IN: 0x00014C18(Code_Near_Call)
  0001215D  4EFF              aadd    #-1, SP
  0001215F  F731000101838A    add     #1, *(#word_30714)  ; XREF OUT: 0x00030714:word_30714
  00012166  760050A8          mov     #50h, AR2
  0001216A  A93101838A        mov     *(#word_30714), AR1  ; XREF OUT: 0x00030714:word_30714
  0001216F  1294A4            cmpu    AR1 < AR2, TC1
  00012172  21                || nop
  00012173  046423            bcc     loc_12199, TC1  ; XREF OUT: 0x00012199:loc_12199
  00012176  E6310001838A      mov     #0, *(#word_30714)  ; XREF OUT: 0x00030714:word_30714
  0001217C  EC318E0182E2      amar    *(#word_305C4), XAR0  ; XREF OUT: 0x000305C4:word_305C4
  00012182  E63100018388      mov     #0, *(#word_30710)  ; XREF OUT: 0x00030710:word_30710
  00012188  EC01BE            amar    *AR0, XAR3
  0001218B  4D9F              || rpt #9Fh
  0001218D  E66300            mov     #0, *AR3+
  00012190  A431018388        mov     *(#word_30710), T0  ; XREF OUT: 0x00030710:word_30710
  00012195  6C013B17          call    sub_13B17  ; XREF OUT: 0x00013B17:sub_13B17
loc_12199:
  ; XREF IN: 0x00012173(Code_Near_Jump)
  00012199  4E01              aadd    #1, SP
  0001219B  4804              ret
