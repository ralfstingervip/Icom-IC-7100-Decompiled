; ============================================================================
; Function: sub_15A00
; Address:  0x00015A00 - 0x00015A36 (size=54 bytes, chunks=1)
; Callers (2):
;   <- 0x000135BE (sub_133B3) [Code_Near_Call]
;   <- 0x00016330 (sub_1623F) [Code_Near_Call]
; Callees (3):
;   -> 0x00010C1D (sub_10C1D) [Code_Near_Call]
;   -> 0x00013ACC (sub_13ACC) [Code_Near_Call]
;   -> 0x00013967 (sub_13967) [Code_Near_Call]
; ============================================================================

sub_15A00:
  ; XREF IN: 0x000135BE(Code_Near_Call), 0x00016330(Code_Near_Call)
  00015A00  4EFF              aadd    #-1, SP
  00015A02  EC31BE0049DD      amar    *(#word_93BA), XAR3  ; XREF OUT: 0x000093BA:word_93BA
  00015A08  4C01              rpt     #1
  00015A0A  E66300            mov     #0, *AR3+
  00015A0D  EC318E000000      amar    *(#IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00015A13  6C010C1D          call    sub_10C1D  ; XREF OUT: 0x00010C1D:sub_10C1D
  00015A17  EC31BE0049DF      amar    *(#word_93BE), XAR3  ; XREF OUT: 0x000093BE:word_93BE
  00015A1D  4C08              rpt     #8
  00015A1F  E66300            mov     #0, *AR3+
  00015A22  E631000049DE      mov     #0, *(#word_93BC)  ; XREF OUT: 0x000093BC:word_93BC
  00015A28  3C04              mov     #0, T0
  00015A2A  6C013ACC          call    sub_13ACC  ; XREF OUT: 0x00013ACC:sub_13ACC
  00015A2E  6C013967          call    sub_13967  ; XREF OUT: 0x00013967:sub_13967
  00015A32  4E01              aadd    #1, SP
  00015A34  4804              ret
