; ============================================================================
; Function: sub_22943
; Address:  0x00022943 - 0x00022994 (size=81 bytes, chunks=1)
; Callers (2):
;   <- 0x000250A5 (sub_24D78) [Code_Near_Call]
;   <- 0x00028DD9 (sub_28CF4) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
; ============================================================================

sub_22943:
  ; XREF IN: 0x000250A5(Code_Near_Call), 0x00028DD9(Code_Near_Call)
  00022943  50D5              pshboth XAR5
  00022945  3C00              mov     #0, AC0
  00022947  76003858          mov     #38h, T1
  0002294B  EC01DE            amar    *AR0, XAR5
  0002294E  3D04              || mov #0, T0
  00022950  E6A101            mov     #1, *AR5
  00022953  E6B30E            mov     #0Eh, *(AR5+T1)
  00022956  E6B9FF            mov     #-1, +AR5
  00022959  FBB56014          mov     #6014h, *(AR5-T1)
  0002295D  E6B7FF            mov     #-1, *AR5(T1)
  00022960  FBAD40000008      mov     #4000h, *AR5(#8)
  00022966  E6AD000009        mov     #0, *AR5(#9)
  0002296B  E6AD000043        mov     #0, *AR5(#43h)
  00022970  8EBD8B14080A      mov     AC0, dbl(*(AR5+T0B))
  00022976  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  0002297A  FBAD33330042      mov     #3333h, *AR5(#42h)
  00022980  E6AD000044        mov     #0, *AR5(#44h)
  00022985  FBAD38000045      mov     #3800h, *AR5(#45h)
  0002298B  E6AD000046        mov     #0, *AR5(#46h)
  00022990  50D4              popboth XAR5
  00022992  4804              ret
