; ============================================================================
; Function: sub_199A2
; Address:  0x000199A2 - 0x000199E0 (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0x00019A4C (_c_int00) [Code_Near_Call]
; Callees (1):
;   -> 0x00019A75 (unknown) [Code_Near_Call]
; ============================================================================

sub_199A2:
  ; XREF IN: 0x00019A4C(Code_Near_Call)
  000199A2  5066              psh     T2
  000199A4  ED3108004A40      mov     dbl(*(#dword_9480)), AC0  ; XREF OUT: 0x00009480:dword_9480
  000199AA  2246              mov     T0, T2
  000199AC  9200              call    AC0
  000199AE  ED3108004A46      mov     dbl(*(#dword_948C)), AC0  ; XREF OUT: 0x0000948C:dword_948C
  000199B4  6500              bcc     loc_199C0, AC0 == #0  ; XREF OUT: 0x000199C0:loc_199C0
  000199B6  ED3108004A46      mov     dbl(*(#dword_948C)), AC0  ; XREF OUT: 0x0000948C:dword_948C
  000199BC  2264              mov     T2, T0
  000199BE  9200              call    AC0
loc_199C0:
  ; XREF IN: 0x000199B4(Code_Near_Jump)
  000199C0  ED3108004A44      mov     dbl(*(#dword_9488)), AC0  ; XREF OUT: 0x00009488:dword_9488
  000199C6  6400              bcc     loc_199D0, AC0 == #0  ; XREF OUT: 0x000199D0:loc_199D0
  000199C8  ED3108004A44      mov     dbl(*(#dword_9488)), AC0  ; XREF OUT: 0x00009488:dword_9488
  000199CE  9200              call    AC0
loc_199D0:
  ; XREF IN: 0x000199C6(Code_Near_Jump)
  000199D0  ED3108004A42      mov     dbl(*(#dword_9484)), AC0  ; XREF OUT: 0x00009484:dword_9484
  000199D6  9200              call    AC0
  000199D8  6C019A75          call    byte_19A75  ; XREF OUT: 0x00019A75:byte_19A75
  000199DC  5062              pop     T2
  000199DE  4804              ret
