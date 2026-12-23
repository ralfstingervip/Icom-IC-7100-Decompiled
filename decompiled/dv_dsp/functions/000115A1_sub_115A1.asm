; ============================================================================
; Function: sub_115A1
; Address:  0x000115A1 - 0x000115DA (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0x00015A45 (sub_15A36) [Code_Near_Call]
; ============================================================================

sub_115A1:
  ; XREF IN: 0x00015A45(Code_Near_Call)
  000115A1  C43100479E        mov     T0, *(#word_8F3C)  ; XREF OUT: 0x00008F3C:word_8F3C
  000115A6  E63130004743      mov     #30h, *(#word_8E86)  ; XREF OUT: 0x00008E86:word_8E86
  000115AC  3C00              mov     #0, AC0
  000115AE  EB3108004734      mov     AC0, dbl(*(#dword_8E68))  ; XREF OUT: 0x00008E68:dword_8E68
  000115B4  E631000047A0      mov     #0, *(#word_8F40)  ; XREF OUT: 0x00008F40:word_8F40
  000115BA  E631000047A2      mov     #0, *(#word_8F44)  ; XREF OUT: 0x00008F44:word_8F44
  000115C0  E631000047A1      mov     #0, *(#word_8F42)  ; XREF OUT: 0x00008F42:word_8F42
  000115C6  E631000047A6      mov     #0, *(#word_8F4C)  ; XREF OUT: 0x00008F4C:word_8F4C
  000115CC  E631000047A3      mov     #0, *(#word_8F46)  ; XREF OUT: 0x00008F46:word_8F46
  000115D2  E631000047A5      mov     #0, *(#word_8F4A)  ; XREF OUT: 0x00008F4A:word_8F4A
  000115D8  4804              ret
