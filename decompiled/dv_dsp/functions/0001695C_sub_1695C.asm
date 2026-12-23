; ============================================================================
; Function: sub_1695C
; Address:  0x0001695C - 0x00016995 (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0x000163FF (sub_1638A) [Code_Near_Call]
; Callees (4):
;   -> 0x00016523 (sub_16523) [Code_Near_Call]
;   -> 0x00016499 (sub_16499) [Code_Near_Call]
;   -> 0x000168AC (sub_168AC) [Code_Near_Call]
;   -> 0x00016932 (sub_16932) [Code_Near_Call]
; ============================================================================

sub_1695C:
  ; XREF IN: 0x000163FF(Code_Near_Call)
  0001695C  4EFF              aadd    #-1, SP
  0001695E  DC51001C09        btst    #0, port(#1C09h), TC1
  00016963  04742B            bcc     loc_16991, !TC1  ; XREF OUT: 0x00016991:loc_16991
  00016966  A931004A48        mov     *(#word_9490), AR1  ; XREF OUT: 0x00009490:word_9490
  0001696B  040923            bcc     loc_16991, AR1 == #0  ; XREF OUT: 0x00016991:loc_16991
  0001696E  6C016523          call    sub_16523  ; XREF OUT: 0x00016523:sub_16523
  00016972  04141C            bcc     loc_16991, T0 != #0  ; XREF OUT: 0x00016991:loc_16991
  00016975  6C016499          call    sub_16499  ; XREF OUT: 0x00016499:sub_16499
  00016979  041415            bcc     loc_16991, T0 != #0  ; XREF OUT: 0x00016991:loc_16991
  0001697C  46B3              bset    INTM
  0001697E  20                nop
  0001697F  20                nop
  00016980  20                nop
  00016981  20                nop
  00016982  20                nop
  00016983  E63100004A49      mov     #0, *(#word_9492)  ; XREF OUT: 0x00009492:word_9492
  00016989  08FF20            call    sub_168AC  ; XREF OUT: 0x000168AC:sub_168AC
  0001698C  08FFA3            call    sub_16932  ; XREF OUT: 0x00016932:sub_16932
  0001698F  46B2              bclr    INTM
loc_16991:
  ; XREF IN: 0x00016963(Code_Near_Jump), 0x0001696B(Code_Near_Jump), 0x00016972(Code_Near_Jump), 0x00016979(Code_Near_Jump)
  00016991  4E01              aadd    #1, SP
  00016993  4804              ret
