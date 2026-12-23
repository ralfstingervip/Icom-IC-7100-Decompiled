; ============================================================================
; Function: sub_2B593
; Address:  0x0002B593 - 0x0002B5C0 (size=45 bytes, chunks=1)
; Callers (3):
;   <- 0x00022E49 (sub_22BEB) [Code_Near_Call]
;   <- 0x00022EA8 (sub_22BEB) [Code_Near_Call]
;   <- 0x000289EE (sub_287E7) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_2B593:
  ; XREF IN: 0x00022E49(Code_Near_Call), 0x00022EA8(Code_Near_Call), 0x000289EE(Code_Near_Call)
  0002B593  4EFF              aadd    #-1, SP
  0002B595  802004            mov     *AR1, *AR0
  0002B598  AA33              mov     *AR1(short(#1)), AR2
  0002B59A  76003848          mov     #38h, T0
  0002B59E  CA13              mov     AR2, *AR0(short(#1))
  0002B5A0  AA35              mov     *AR1(short(#2)), AR2
  0002B5A2  CA15              mov     AR2, *AR0(short(#2))
  0002B5A4  ED3908            mov     dbl(*AR1(short(#4))), AC0
  0002B5A7  EB1908            mov     AC0, dbl(*AR0(short(#4)))
  0002B5AA  AA3D              mov     *AR1(short(#6)), AR2
  0002B5AC  CA1D              mov     AR2, *AR0(short(#6))
  0002B5AE  8A3F              mov     *AR1(short(#7)), AR2
  0002B5B0  9A1C08            || aadd #8, AR1
  0002B5B3  8C1F8A1408        mov     AR2, *AR0(short(#7))
  0002B5B8  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  0002B5BC  4E01              aadd    #1, SP
  0002B5BE  4804              ret
