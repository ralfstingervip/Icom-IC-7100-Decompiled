; ============================================================================
; Function: sub_16B1D
; Address:  0x00016B1D - 0x00016B47 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0x000161EF (sub_1619A) [Code_Near_Call]
; ============================================================================

sub_16B1D:
  ; XREF IN: 0x000161EF(Code_Near_Call)
  00016B1D  E651602800        mov     #60h, port(#2800h)
  00016B22  E6511C2804        mov     #1Ch, port(#2804h)
  00016B27  E651282814        mov     #28h, port(#2814h)
  00016B2C  A9512800          mov     port(#2800h), AR1
  00016B30  EC1E90            bset    @0Fh, AR1
  00016B33  C9512800          mov     AR1, port(#2800h)
  00016B37  F5310080000000    or      #80h, *(#IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00016B3E  F5310020000000    or      #20h, *(#IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00016B45  4804              ret
