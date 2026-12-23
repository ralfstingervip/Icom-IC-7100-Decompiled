; ============================================================================
; Function: sub_11980
; Address:  0x00011980 - 0x000119B9 (size=57 bytes, chunks=1)
; Callees (1):
;   -> 0x00011914 (sub_11914) [Code_Near_Call]
; ============================================================================

sub_11980:
  00011980  4EFF              aadd    #-1, SP
  00011982  08FF8F            call    sub_11914  ; XREF OUT: 0x00011914:sub_11914
  00011985  041422            bcc     loc_119AA, T0 != #0  ; XREF OUT: 0x000119AA:loc_119AA
  00011988  EC31AE0045AE      amar    *(#word_8B5C), XAR2  ; XREF OUT: 0x00008B5C:word_8B5C
  0001198E  EC41BE            amar    *AR2, XAR3
  00011991  1452B4            aadd    #52h, AR3
  00011994  1429A4            aadd    #29h, AR2
  00011997  4C28              rpt     #28h
  00011999  806514            mov     *AR3+, *AR2+
  0001199C  E63164004727      mov     #64h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
  000119A2  E63101004742      mov     #1, *(#word_8E84)  ; XREF OUT: 0x00008E84:word_8E84
  000119A8  4A06              b       loc_119B0  ; XREF OUT: 0x000119B0:loc_119B0
loc_119AA:
  ; XREF IN: 0x00011985(Code_Near_Jump)
  000119AA  E63168004727      mov     #68h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
loc_119B0:
  ; XREF IN: 0x000119A8(Code_Near_Jump)
  000119B0  A431004727        mov     *(#word_8E4E), T0  ; XREF OUT: 0x00008E4E:word_8E4E
  000119B5  4E01              aadd    #1, SP
  000119B7  4804              ret
