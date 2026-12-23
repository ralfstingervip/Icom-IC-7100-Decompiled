; ============================================================================
; Function: sub_116BE
; Address:  0x000116BE - 0x000116EC (size=46 bytes, chunks=1)
; Callers (2):
;   <- 0x000116F4 (sub_116EC) [Code_Near_Call]
;   <- 0x00011EB6 (sub_11E9A) [Code_Near_Call]
; Callees (1):
;   -> 0x0001169A (sub_1169A) [Code_Near_Call]
; ============================================================================

sub_116BE:
  ; XREF IN: 0x000116F4(Code_Near_Call), 0x00011EB6(Code_Near_Call)
  000116BE  4EFF              aadd    #-1, SP
  000116C0  9081              mov     XAR0, AC1
  000116C2  901A              mov     AC1, XAR2
  000116C4  9090              mov     XAR1, AC0
  000116C6  B445              amar    *AR2-
  000116C8  FB31FFFF00479B    mov     #-1, *(#word_8F36)  ; XREF OUT: 0x00008F36:word_8F36
  000116CF  2610              sub     AC1, AC0
  000116D1  4010              add     #1, AC0
  000116D3  220C              mov     AC0, AR4
  000116D5  660C              bcc     loc_116E3, AR4 == #0  ; XREF OUT: 0x000116E3:loc_116E3
loc_116D7:
  ; XREF IN: 0x000116E0(Code_Near_Jump)
  000116D7  A44F0001          mov     *+AR2(#1), T0
  000116DB  08FFBC            call    sub_1169A  ; XREF OUT: 0x0001169A:sub_1169A
  000116DE  421C              sub     #1, AR4
  000116E0  041CF4            bcc     loc_116D7, AR4 != #0  ; XREF OUT: 0x000116D7:loc_116D7
loc_116E3:
  ; XREF IN: 0x000116D5(Code_Near_Jump)
  000116E3  A43100479B        mov     *(#word_8F36), T0  ; XREF OUT: 0x00008F36:word_8F36
  000116E8  4E01              aadd    #1, SP
  000116EA  4804              ret
