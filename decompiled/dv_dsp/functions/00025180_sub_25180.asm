; ============================================================================
; Function: sub_25180
; Address:  0x00025180 - 0x000251BC (size=60 bytes, chunks=1)
; Callers (5):
;   <- 0x000254C9 (sub_253D6) [Code_Near_Call]
;   <- 0x00025595 (sub_253D6) [Code_Near_Call]
;   <- 0x00029FB8 (sub_29EAB) [Code_Near_Call]
;   <- 0x00029FC4 (sub_29EAB) [Code_Near_Call]
;   <- 0x00029FF4 (sub_29EAB) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_25180:
  ; XREF IN: 0x000254C9(Code_Near_Call), 0x00025595(Code_Near_Call), 0x00029FB8(Code_Near_Call), 0x00029FC4(Code_Near_Call), 0x00029FF4(Code_Near_Call)
  00025180  4EFF              aadd    #-1, SP
  00025182  802004            mov     *AR1, *AR0
  00025185  AA3D              mov     *(AR1+T0B), AR2
  00025187  CA1D              mov     AR2, *(AR0+T0B)
  00025189  76003848          mov     #38h, T0
  0002518D  AA35              mov     *(AR1-T1), AR2
  0002518F  CA15              mov     AR2, *(AR0-T1)
  00025191  AA33              mov     *(AR1+T1), AR2
  00025193  CA13              mov     AR2, *(AR0+T1)
  00025195  AA2D0042          mov     *AR1(#42h), AR2
  00025199  CA0D0042          mov     AR2, *AR0(#42h)
  0002519D  ED3908            mov     dbl(+AR1), AC0
  000251A0  EB1908            mov     AC0, dbl(+AR0)
  000251A3  AA3F              mov     *(AR1-T0B), AR2
  000251A5  3D00              || mov #0, AC0
  000251A7  EB0D080040        mov     AC0, dbl(*AR0(#40h))
  000251AC  140894            aadd    #8, AR1
  000251AF  8C1F8A1408        mov     AR2, *(AR0-T0B)
  000251B4  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  000251B8  4E01              aadd    #1, SP
  000251BA  4804              ret
