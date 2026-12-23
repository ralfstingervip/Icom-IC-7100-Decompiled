; ============================================================================
; Function: sub_1228B
; Address:  0x0001228B - 0x000122B8 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0x0001376E (sub_133B3) [Code_Near_Call]
; Callees (3):
;   -> 0x0001432E (sub_1432E) [Code_Near_Call]
;   -> 0x0001463B (sub_1463B) [Code_Near_Call]
;   -> 0x00014B09 (sub_14B09) [Code_Near_Call]
; ============================================================================

sub_1228B:
  ; XREF IN: 0x0001376E(Code_Near_Call)
  0001228B  4EFF              aadd    #-1, SP
  0001228D  A931004A2C        mov     *(#word_9458), AR1  ; XREF OUT: 0x00009458:word_9458
  00012292  04191F            bcc     loc_122B4, AR1 != #0  ; XREF OUT: 0x000122B4:loc_122B4
  00012295  A931004A1F        mov     *(#word_943E), AR1  ; XREF OUT: 0x0000943E:word_943E
  0001229A  040917            bcc     loc_122B4, AR1 == #0  ; XREF OUT: 0x000122B4:loc_122B4
  0001229D  EC31BE0182E2      amar    *(#word_305C4), XAR3  ; XREF OUT: 0x000305C4:word_305C4
  000122A3  4CAB              rpt     #0ABh
  000122A5  E66300            mov     #0, *AR3+
  000122A8  6C01432E          call    sub_1432E  ; XREF OUT: 0x0001432E:sub_1432E
  000122AC  6C01463B          call    sub_1463B  ; XREF OUT: 0x0001463B:sub_1463B
  000122B0  6C014B09          call    sub_14B09  ; XREF OUT: 0x00014B09:sub_14B09
loc_122B4:
  ; XREF IN: 0x00012292(Code_Near_Jump), 0x0001229A(Code_Near_Jump)
  000122B4  4E01              aadd    #1, SP
  000122B6  4804              ret
