; ============================================================================
; Function: sub_125E0
; Address:  0x000125E0 - 0x00012618 (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0x000156EB (sub_156C5) [Code_Near_Call]
; ============================================================================

sub_125E0:
  ; XREF IN: 0x000156EB(Code_Near_Call)
  000125E0  7600D4A8          mov     #0D4h, AR2
  000125E4  A931018B66        mov     *(#word_316CC), AR1  ; XREF OUT: 0x000316CC:word_316CC
  000125E9  1294A4            cmpu    AR1 < AR2, TC1
  000125EC  21                || nop
  000125ED  3C09              mov     #0, AR1
  000125EF  9EF4              xccpart !TC1
  000125F1  7DFFFF09          and     #0FFFFh, AR1, AC0
  000125F5  1A0010            or      #0, AC0, AC1
  000125F8  104301            add     AC0 << #1, AC1
  000125FB  7A00010A          mov     #1 << #16, AC0
  000125FF  7E838E00          or      #838Eh, AC0, AC0
  00012603  2410              add     AC1, AC0
  00012605  9008              mov     AC0, XAR0
  00012607  4019              add     #1, AR1
  00012609  1294A4            cmpu    AR1 < AR2, TC1
  0001260C  21                || nop
  0001260D  3C09              mov     #0, AR1
  0001260F  9EF4              xccpart !TC1
  00012611  C931018B66        mov     AR1, *(#word_316CC)  ; XREF OUT: 0x000316CC:word_316CC
  00012616  4804              ret
