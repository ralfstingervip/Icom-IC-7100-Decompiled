; ============================================================================
; Function: sub_11E4A
; Address:  0x00011E4A - 0x00011E9A (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0x00015D20 (sub_15CF2) [Code_Near_Call]
; Callees (2):
;   -> 0x00011C37 (sub_11C37) [Code_Near_Call]
;   -> 0x00010C6A (sub_10C6A) [Code_Near_Call]
; ============================================================================

sub_11E4A:
  ; XREF IN: 0x00015D20(Code_Near_Call)
  00011E4A  4EFF              aadd    #-1, SP
  00011E4C  EC31BE004736      amar    *(#word_8E6C), XAR3  ; XREF OUT: 0x00008E6C:word_8E6C
  00011E52  4C06              rpt     #6
  00011E54  E66300            mov     #0, *AR3+
  00011E57  EC31BE00473D      amar    *(#word_8E7A), XAR3  ; XREF OUT: 0x00008E7A:word_8E7A
  00011E5D  4C07              rpt     #7
  00011E5F  E66300            mov     #0, *AR3+
  00011E62  EC31BE00479F      amar    *(#word_8F3E), XAR3  ; XREF OUT: 0x00008F3E:word_8F3E
  00011E68  4C08              rpt     #8
  00011E6A  E66300            mov     #0, *AR3+
  00011E6D  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  00011E73  4C05              rpt     #5
  00011E75  E66300            mov     #0, *AR3+
  00011E78  08FDBC            call    sub_11C37  ; XREF OUT: 0x00011C37:sub_11C37
  00011E7B  08EDEC            call    sub_10C6A  ; XREF OUT: 0x00010C6A:sub_10C6A
  00011E7E  E631000047AD      mov     #0, *(#word_8F5A)  ; XREF OUT: 0x00008F5A:word_8F5A
  00011E84  E6310000479D      mov     #0, *(#word_8F3A)  ; XREF OUT: 0x00008F3A:word_8F3A
  00011E8A  E631000047A8      mov     #0, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00011E90  E6310000479F      mov     #0, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  00011E96  4E01              aadd    #1, SP
  00011E98  4804              ret
