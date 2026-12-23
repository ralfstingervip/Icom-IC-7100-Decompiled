; ============================================================================
; Function: sub_16355
; Address:  0x00016355 - 0x0001638A (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0x000163F8 (sub_1638A) [Code_Near_Call]
; Callees (7):
;   -> 0x000149C0 (sub_149C0) [Code_Near_Call]
;   -> 0x000156C5 (sub_156C5) [Code_Near_Call]
;   -> 0x0001473C (sub_1473C) [Code_Near_Call]
;   -> 0x0001486F (sub_1486F) [Code_Near_Call]
;   -> 0x00013D0B (sub_13D0B) [Code_Near_Call]
;   -> 0x00014B17 (sub_14B17) [Code_Near_Call]
;   -> 0x00014CF8 (sub_14CF8) [Code_Near_Call]
; ============================================================================

sub_16355:
  ; XREF IN: 0x000163F8(Code_Near_Call)
  00016355  4EFF              aadd    #-1, SP
  00016357  6C0149C0          call    sub_149C0  ; XREF OUT: 0x000149C0:sub_149C0
  0001635B  6C0156C5          call    sub_156C5  ; XREF OUT: 0x000156C5:sub_156C5
  0001635F  A931004A2C        mov     *(#word_9458), AR1  ; XREF OUT: 0x00009458:word_9458
  00016364  040917            bcc     loc_1637E, AR1 == #0  ; XREF OUT: 0x0001637E:loc_1637E
  00016367  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  0001636C  6319              bcc     loc_16374, AR1 != #0  ; XREF OUT: 0x00016374:loc_16374
  0001636E  6C01473C          call    sub_1473C  ; XREF OUT: 0x0001473C:sub_1473C
  00016372  4A0E              b       loc_16382  ; XREF OUT: 0x00016382:loc_16382
loc_16374:
  ; XREF IN: 0x0001636C(Code_Near_Jump)
  00016374  6C01486F          call    sub_1486F  ; XREF OUT: 0x0001486F:sub_1486F
  00016378  6C013D0B          call    sub_13D0B  ; XREF OUT: 0x00013D0B:sub_13D0B
  0001637C  4A04              b       loc_16382  ; XREF OUT: 0x00016382:loc_16382
loc_1637E:
  ; XREF IN: 0x00016364(Code_Near_Jump)
  0001637E  6C014B17          call    sub_14B17  ; XREF OUT: 0x00014B17:sub_14B17
loc_16382:
  ; XREF IN: 0x00016372(Code_Near_Jump), 0x0001637C(Code_Near_Jump)
  00016382  6C014CF8          call    sub_14CF8  ; XREF OUT: 0x00014CF8:sub_14CF8
  00016386  4E01              aadd    #1, SP
  00016388  4804              ret
