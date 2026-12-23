; ============================================================================
; Function: sub_14AE7
; Address:  0x00014AE7 - 0x00014B09 (size=34 bytes, chunks=1)
; Callers (8):
;   <- 0x000135B0 (sub_133B3) [Code_Near_Call]
;   <- 0x00013617 (sub_133B3) [Code_Near_Call]
;   <- 0x00015BCF (sub_15A70) [Code_Near_Call]
;   <- 0x00015C55 (sub_15A70) [Code_Near_Call]
;   <- 0x00015CBF (sub_15A70) [Code_Near_Call]
;   <- 0x000161C2 (sub_1619A) [Code_Near_Call]
;   <- 0x00016275 (sub_1623F) [Code_Near_Call]
;   <- 0x000162D3 (sub_1623F) [Code_Near_Call]
; Callees (2):
;   -> 0x000129E2 (sub_129E2) [Code_Near_Call]
;   -> 0x00014F28 (sub_14F28) [Code_Near_Call]
; ============================================================================

sub_14AE7:
  ; XREF IN: 0x000135B0(Code_Near_Call), 0x00013617(Code_Near_Call), 0x00015BCF(Code_Near_Call), 0x00015C55(Code_Near_Call), 0x00015CBF(Code_Near_Call), 0x000161C2(Code_Near_Call), 0x00016275(Code_Near_Call), 0x000162D3(Code_Near_Call)
  00014AE7  4EFF              aadd    #-1, SP
  00014AE9  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  00014AEE  6319              bcc     loc_14AF6, AR1 != #0  ; XREF OUT: 0x00014AF6:loc_14AF6
  00014AF0  6C0129E2          call    sub_129E2  ; XREF OUT: 0x000129E2:sub_129E2
  00014AF4  4A09              b       loc_14AFF  ; XREF OUT: 0x00014AFF:loc_14AFF
loc_14AF6:
  ; XREF IN: 0x00014AEE(Code_Near_Jump)
  00014AF6  A431004A2F        mov     *(#word_945E), T0  ; XREF OUT: 0x0000945E:word_945E
  00014AFB  6C014F28          call    sub_14F28  ; XREF OUT: 0x00014F28:sub_14F28
loc_14AFF:
  ; XREF IN: 0x00014AF4(Code_Near_Jump)
  00014AFF  E63101001919      mov     #1, *(#word_3232)  ; XREF OUT: 0x00003232:word_3232
  00014B05  4E01              aadd    #1, SP
  00014B07  4804              ret
