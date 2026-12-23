; ============================================================================
; Function: sub_15A36
; Address:  0x00015A36 - 0x00015A70 (size=58 bytes, chunks=1)
; Callers (8):
;   <- 0x000135C4 (sub_133B3) [Code_Near_Call]
;   <- 0x00013622 (sub_133B3) [Code_Near_Call]
;   <- 0x00015BD3 (sub_15A70) [Code_Near_Call]
;   <- 0x00015C59 (sub_15A70) [Code_Near_Call]
;   <- 0x00015CC3 (sub_15A70) [Code_Near_Call]
;   <- 0x000161CE (sub_1619A) [Code_Near_Call]
;   <- 0x00016280 (sub_1623F) [Code_Near_Call]
;   <- 0x000162DE (sub_1623F) [Code_Near_Call]
; Callees (5):
;   -> 0x000115A1 (sub_115A1) [Code_Near_Call]
;   -> 0x00012E6C (sub_12E6C) [Code_Near_Call]
;   -> 0x00013ACC (sub_13ACC) [Code_Near_Call]
;   -> 0x00013967 (sub_13967) [Code_Near_Call]
;   -> 0x000144ED (sub_144ED) [Code_Near_Call]
; ============================================================================

sub_15A36:
  ; XREF IN: 0x000135C4(Code_Near_Call), 0x00013622(Code_Near_Call), 0x00015BD3(Code_Near_Call), 0x00015C59(Code_Near_Call), 0x00015CC3(Code_Near_Call), 0x000161CE(Code_Near_Call), 0x00016280(Code_Near_Call), 0x000162DE(Code_Near_Call)
  00015A36  4EFF              aadd    #-1, SP
  00015A38  EC31BE0049DD      amar    *(#word_93BA), XAR3  ; XREF OUT: 0x000093BA:word_93BA
  00015A3E  4C01              rpt     #1
  00015A40  E66300            mov     #0, *AR3+
  00015A43  3C04              mov     #0, T0
  00015A45  6C0115A1          call    sub_115A1  ; XREF OUT: 0x000115A1:sub_115A1
  00015A49  6C012E6C          call    sub_12E6C  ; XREF OUT: 0x00012E6C:sub_12E6C
  00015A4D  EC31BE0049DF      amar    *(#word_93BE), XAR3  ; XREF OUT: 0x000093BE:word_93BE
  00015A53  4C08              rpt     #8
  00015A55  E66300            mov     #0, *AR3+
  00015A58  E631000049DE      mov     #0, *(#word_93BC)  ; XREF OUT: 0x000093BC:word_93BC
  00015A5E  3C04              mov     #0, T0
  00015A60  6C013ACC          call    sub_13ACC  ; XREF OUT: 0x00013ACC:sub_13ACC
  00015A64  6C013967          call    sub_13967  ; XREF OUT: 0x00013967:sub_13967
  00015A68  6C0144ED          call    sub_144ED  ; XREF OUT: 0x000144ED:sub_144ED
  00015A6C  4E01              aadd    #1, SP
  00015A6E  4804              ret
