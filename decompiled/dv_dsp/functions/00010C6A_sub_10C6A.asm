; ============================================================================
; Function: sub_10C6A
; Address:  0x00010C6A - 0x00010CDC (size=114 bytes, chunks=1)
; Callers (3):
;   <- 0x0001150E (sub_10CDC) [Code_Near_Call]
;   <- 0x00011E19 (sub_11E14) [Code_Near_Call]
;   <- 0x00011E7B (sub_11E4A) [Code_Near_Call]
; ============================================================================

sub_10C6A:
  ; XREF IN: 0x0001150E(Code_Near_Call), 0x00011E19(Code_Near_Call), 0x00011E7B(Code_Near_Call)
  00010C6A  E631000047A2      mov     #0, *(#word_8F44)  ; XREF OUT: 0x00008F44:word_8F44
  00010C70  E631000047A1      mov     #0, *(#word_8F42)  ; XREF OUT: 0x00008F42:word_8F42
  00010C76  E631000047A6      mov     #0, *(#word_8F4C)  ; XREF OUT: 0x00008F4C:word_8F4C
  00010C7C  E631000047A3      mov     #0, *(#word_8F46)  ; XREF OUT: 0x00008F46:word_8F46
  00010C82  E631000047A5      mov     #0, *(#word_8F4A)  ; XREF OUT: 0x00008F4A:word_8F4A
  00010C88  E63100004742      mov     #0, *(#word_8E84)  ; XREF OUT: 0x00008E84:word_8E84
  00010C8E  E63100004744      mov     #0, *(#word_8E88)  ; XREF OUT: 0x00008E88:word_8E88
  00010C94  E63160004741      mov     #60h, *(#word_8E82)  ; XREF OUT: 0x00008E82:word_8E82
  00010C9A  E6310000479C      mov     #0, *(#word_8F38)  ; XREF OUT: 0x00008F38:word_8F38
  00010CA0  E6310000473E      mov     #0, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00010CA6  E6310000473F      mov     #0, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00010CAC  FB3100FF004799    mov     #0FFh, *(#word_8F32)  ; XREF OUT: 0x00008F32:word_8F32
  00010CB3  E63100004740      mov     #0, *(#word_8E80)  ; XREF OUT: 0x00008E80:word_8E80
  00010CB9  E6310000473D      mov     #0, *(#word_8E7A)  ; XREF OUT: 0x00008E7A:word_8E7A
  00010CBF  E63100004727      mov     #0, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
  00010CC5  F03100020047A0    cmp     *(#word_8F40) == #2, TC1  ; XREF OUT: 0x00008F40:word_8F40
  00010CCC  9664              xcc     TC1
  00010CCE  E63130004743      mov     #30h, *(#word_8E86)  ; XREF OUT: 0x00008E86:word_8E86
  00010CD4  E6311300479F      mov     #13h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  00010CDA  4804              ret
