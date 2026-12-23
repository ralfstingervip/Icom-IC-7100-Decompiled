; ============================================================================
; Function: sub_10C1D
; Address:  0x00010C1D - 0x00010C58 (size=59 bytes, chunks=1)
; Callers (1):
;   <- 0x00015A13 (sub_15A00) [Code_Near_Call]
; ============================================================================

sub_10C1D:
  ; XREF IN: 0x00015A13(Code_Near_Call)
  00010C1D  E6310000479F      mov     #0, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  00010C23  E631000047A1      mov     #0, *(#word_8F42)  ; XREF OUT: 0x00008F42:word_8F42
  00010C29  E631000047A2      mov     #0, *(#word_8F44)  ; XREF OUT: 0x00008F44:word_8F44
  00010C2F  E631000047A5      mov     #0, *(#word_8F4A)  ; XREF OUT: 0x00008F4A:word_8F4A
  00010C35  E631000047A6      mov     #0, *(#word_8F4C)  ; XREF OUT: 0x00008F4C:word_8F4C
  00010C3B  E631030047A7      mov     #3, *(#word_8F4E)  ; XREF OUT: 0x00008F4E:word_8F4E
  00010C41  E631000047A3      mov     #0, *(#word_8F46)  ; XREF OUT: 0x00008F46:word_8F46
  00010C47  9080              mov     XAR0, AC0
  00010C49  EC31BE00479F      amar    *(#word_8F3E), XAR3  ; XREF OUT: 0x00008F3E:word_8F3E
  00010C4F  6280              bcc     locret_10C56, AC0 == #0  ; XREF OUT: 0x00010C56:locret_10C56
  00010C51  4C08              rpt     #8
  00010C53  806414            mov     *AR3+, *AR0+
locret_10C56:
  ; XREF IN: 0x00010C4F(Code_Near_Jump)
  00010C56  4804              ret
