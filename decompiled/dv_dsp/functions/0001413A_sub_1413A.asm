; ============================================================================
; Function: sub_1413A
; Address:  0x0001413A - 0x0001414E (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0x00014156 (sub_1414E) [Code_Near_Call]
;   <- 0x0001415D (sub_1414E) [Code_Near_Call]
; ============================================================================

sub_1413A:
  ; XREF IN: 0x00014156(Code_Near_Call), 0x0001415D(Code_Near_Call)
  0001413A  9604              xcc     T0 == #0
  0001413C  F431BFFF002DF6    and     #0BFFFh, *(#word_5BEC)  ; XREF OUT: 0x00005BEC:word_5BEC
  00014143  9614              xcc     T0 != #0
  00014145  F5314000002DF6    or      #4000h, *(#word_5BEC)  ; XREF OUT: 0x00005BEC:word_5BEC
  0001414C  4804              ret
