; ============================================================================
; Function: sub_11E14
; Address:  0x00011E14 - 0x00011E26 (size=18 bytes, chunks=1)
; Callers (2):
;   <- 0x00011E28 (sub_11E26) [Code_Near_Call]
;   <- 0x00011E37 (sub_11E35) [Code_Near_Call]
; Callees (2):
;   -> 0x00011C37 (sub_11C37) [Code_Near_Call]
;   -> 0x00010C6A (sub_10C6A) [Code_Near_Call]
; ============================================================================

sub_11E14:
  ; XREF IN: 0x00011E28(Code_Near_Call), 0x00011E37(Code_Near_Call)
  00011E14  4EFF              aadd    #-1, SP
  00011E16  08FE1E            call    sub_11C37  ; XREF OUT: 0x00011C37:sub_11C37
  00011E19  08EE4E            call    sub_10C6A  ; XREF OUT: 0x00010C6A:sub_10C6A
  00011E1C  E631010047A0      mov     #1, *(#word_8F40)  ; XREF OUT: 0x00008F40:word_8F40
  00011E22  4E01              aadd    #1, SP
  00011E24  4804              ret
