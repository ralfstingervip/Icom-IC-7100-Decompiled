; ============================================================================
; Function: sub_129BC
; Address:  0x000129BC - 0x000129E2 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0x00014788 (sub_1473C) [Code_Near_Call]
; ============================================================================

sub_129BC:
  ; XREF IN: 0x00014788(Code_Near_Call)
  000129BC  3C04              mov     #0, T0
  000129BE  A931018CA9        mov     *(#word_31952), AR1  ; XREF OUT: 0x00031952:word_31952
  000129C3  04091A            bcc     locret_129E0, AR1 == #0  ; XREF OUT: 0x000129E0:locret_129E0
  000129C6  A931018CAA        mov     *(#word_31954), AR1  ; XREF OUT: 0x00031954:word_31954
  000129CB  041912            bcc     locret_129E0, AR1 != #0  ; XREF OUT: 0x000129E0:locret_129E0
  000129CE  A931018CA8        mov     *(#word_31950), AR1  ; XREF OUT: 0x00031950:word_31950
  000129D3  AA31018CA7        mov     *(#word_3194E), AR2  ; XREF OUT: 0x0003194E:word_3194E
  000129D8  12A094            cmpu    AR2 == AR1, TC1
  000129DB  21                || nop
  000129DC  3C14              mov     #1, T0
  000129DE  9EF4              xccpart !TC1
locret_129E0:
  ; XREF IN: 0x000129C3(Code_Near_Jump), 0x000129CB(Code_Near_Jump)
  000129E0  4804              ret
