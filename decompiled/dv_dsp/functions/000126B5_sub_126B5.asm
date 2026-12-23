; ============================================================================
; Function: sub_126B5
; Address:  0x000126B5 - 0x000126D3 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0x000156DD (sub_156C5) [Code_Near_Call]
; ============================================================================

sub_126B5:
  ; XREF IN: 0x000156DD(Code_Near_Call)
  000126B5  3C04              mov     #0, T0
  000126B7  A931018B64        mov     *(#word_316C8), AR1  ; XREF OUT: 0x000316C8:word_316C8
  000126BC  040912            bcc     locret_126D1, AR1 == #0  ; XREF OUT: 0x000126D1:locret_126D1
  000126BF  A931018B66        mov     *(#word_316CC), AR1  ; XREF OUT: 0x000316CC:word_316CC
  000126C4  AA31018B65        mov     *(#word_316CA), AR2  ; XREF OUT: 0x000316CA:word_316CA
  000126C9  12A094            cmpu    AR2 == AR1, TC1
  000126CC  21                || nop
  000126CD  3C14              mov     #1, T0
  000126CF  9EF4              xccpart !TC1
locret_126D1:
  ; XREF IN: 0x000126BC(Code_Near_Jump)
  000126D1  4804              ret
