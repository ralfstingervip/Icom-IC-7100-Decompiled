; ============================================================================
; Function: sub_FFF31FD3
; Address:  0xFFF31FD3 - 0xFFF31FF9 (size=38 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2F466 (sub_FFF2F3DC) [Code_Near_Call]
;   <- 0xFFF31B8A (sub_FFF31B1B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; ============================================================================

sub_FFF31FD3:
  ; XREF IN: 0xFFF2F466(Code_Near_Call), 0xFFF31B8A(Code_Near_Call)
  FFF31FD3  6E67              pushm   r6-r7
  FFF31FD5  EF37              mov.l   r3, r7
  FFF31FD7  5B23              movu.b  r2, r3
  FFF31FD9  754220            mov.l   #20h, r2 ; ' '
  FFF31FDC  EF16              mov.l   r1, r6
  FFF31FDE  7F88              sstr.b
  FFF31FE0  6040              sub     #4, sp
  FFF31FE2  EC71              mov.l   [r7], r1
  FFF31FE4  F80505            mov.w   #5, 4+var_4[sp]
  FFF31FE7  6624              mov.l   #2, r4
  FFF31FE9  6613              mov.l   #1, r3
  FFF31FEB  EF62              mov.l   r6, r2
  FFF31FED  059130FF          bsr.a   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF31FF1  6240              add     #4, sp
  FFF31FF3  3C6268            mov.b   #68h, 2[r6] ; 'h'
  FFF31FF6  3F6702            rtsd    #8, r6-r7
