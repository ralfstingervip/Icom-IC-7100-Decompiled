; ============================================================================
; Function: sub_140BF
; Address:  0x000140BF - 0x000140ED (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0x000140FB (sub_140ED) [Code_Near_Call]
; ============================================================================

sub_140BF:
  ; XREF IN: 0x000140FB(Code_Near_Call)
  000140BF  F53100FF002D01    or      #0FFh, *(#word_5A02)  ; XREF OUT: 0x00005A02:word_5A02
  000140C6  F431FF84002D01    and     #0FF84h, *(#word_5A02)  ; XREF OUT: 0x00005A02:word_5A02
  000140CD  E63104002D02      mov     #4, *(#word_5A04)  ; XREF OUT: 0x00005A04:word_5A04
  000140D3  E63121002D04      mov     #21h, *(#word_5A08)  ; XREF OUT: 0x00005A08:word_5A08
  000140D9  E631EA002D05      mov     #-16h, *(#word_5A0A)  ; XREF OUT: 0x00005A0A:word_5A0A
  000140DF  E63150002D06      mov     #50h, *(#word_5A0C)  ; XREF OUT: 0x00005A0C:word_5A0C
  000140E5  E63150002D07      mov     #50h, *(#word_5A0E)  ; XREF OUT: 0x00005A0E:word_5A0E
  000140EB  4804              ret
