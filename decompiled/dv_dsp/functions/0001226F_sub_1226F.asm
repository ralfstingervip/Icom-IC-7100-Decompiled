; ============================================================================
; Function: sub_1226F
; Address:  0x0001226F - 0x0001228B (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0x00013766 (sub_133B3) [Code_Near_Call]
; Callees (2):
;   -> 0x00014401 (sub_14401) [Code_Near_Call]
;   -> 0x0001463B (sub_1463B) [Code_Near_Call]
; ============================================================================

sub_1226F:
  ; XREF IN: 0x00013766(Code_Near_Call)
  0001226F  4EFF              aadd    #-1, SP
  00012271  A931004A2C        mov     *(#word_9458), AR1  ; XREF OUT: 0x00009458:word_9458
  00012276  6799              bcc     loc_12287, AR1 != #0  ; XREF OUT: 0x00012287:loc_12287
  00012278  A931004A1F        mov     *(#word_943E), AR1  ; XREF OUT: 0x0000943E:word_943E
  0001227D  6409              bcc     loc_12287, AR1 == #0  ; XREF OUT: 0x00012287:loc_12287
  0001227F  6C014401          call    sub_14401  ; XREF OUT: 0x00014401:sub_14401
  00012283  6C01463B          call    sub_1463B  ; XREF OUT: 0x0001463B:sub_1463B
loc_12287:
  ; XREF IN: 0x00012276(Code_Near_Jump), 0x0001227D(Code_Near_Jump)
  00012287  4E01              aadd    #1, SP
  00012289  4804              ret
