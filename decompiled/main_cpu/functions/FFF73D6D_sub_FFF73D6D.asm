; ============================================================================
; Function: sub_FFF73D6D
; Address:  0xFFF73D6D - 0xFFF73DAD (size=64 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF74105 (sub_FFF73FA3) [Code_Near_Call]
;   <- 0xFFF7411B (sub_FFF73FA3) [Code_Near_Call]
;   <- 0xFFF74A44 (sub_FFF749EB) [Code_Near_Call]
;   <- 0xFFF74A59 (sub_FFF749EB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A5BE (sub_FFF7A5BE) [Code_Near_Call]
; ============================================================================

sub_FFF73D6D:
  ; XREF IN: 0xFFF74105(Code_Near_Call), 0xFFF7411B(Code_Near_Call), 0xFFF74A44(Code_Near_Call), 0xFFF74A59(Code_Near_Call)
  FFF73D6D  6E6A              pushm   r6-r10
  FFF73D6F  EF27              mov.l   r2, r7
  FFF73D71  EF1A              mov.l   r1, r10
  FFF73D73  EF28              mov.l   r2, r8
  FFF73D75  FF2623            add     r2, r3, r6
  FFF73D78  5B49              movu.b  r4, r9
  FFF73D7A  2E1F              bra.b   loc_FFF73D99  ; XREF OUT: 0xFFF73D99:loc_FFF73D99
loc_FFF73D7C:
  ; XREF IN: 0xFFF73D9B(Code_Near_Jump)
  FFF73D7C  5875              movu.b  [r7], r5
  FFF73D7E  6105              cmp     #0, r5
  FFF73D80  201D              beq.b   loc_FFF73D9D  ; XREF OUT: 0xFFF73D9D:loc_FFF73D9D
  FFF73D82  4795              cmp     r9, r5
  FFF73D84  2019              beq.b   loc_FFF73D9D  ; XREF OUT: 0xFFF73D9D:loc_FFF73D9D
  FFF73D86  EF71              mov.l   r7, r1
  FFF73D88  05366800          bsr.a   sub_FFF7A5BE  ; XREF OUT: 0xFFF7A5BE:sub_FFF7A5BE
  FFF73D8C  6101              cmp     #0, r1
  FFF73D8E  2B0F              ble.b   loc_FFF73D9D  ; XREF OUT: 0xFFF73D9D:loc_FFF73D9D
  FFF73D90  FF2571            add     r7, r1, r5
  FFF73D93  4765              cmp     r6, r5
  FFF73D95  2408              bgtu.b  loc_FFF73D9D  ; XREF OUT: 0xFFF73D9D:loc_FFF73D9D
  FFF73D97  EF57              mov.l   r5, r7
loc_FFF73D99:
  ; XREF IN: 0xFFF73D7A(Code_Near_Jump)
  FFF73D99  4767              cmp     r6, r7
  FFF73D9B  23E1              bltu.b  loc_FFF73D7C  ; XREF OUT: 0xFFF73D7C:loc_FFF73D7C
loc_FFF73D9D:
  ; XREF IN: 0xFFF73D80(Code_Near_Jump), 0xFFF73D84(Code_Near_Jump), 0xFFF73D8E(Code_Near_Jump), 0xFFF73D95(Code_Near_Jump)
  FFF73D9D  FF0687            sub     r8, r7, r6
  FFF73DA0  EF63              mov.l   r6, r3
  FFF73DA2  EFA1              mov.l   r10, r1
  FFF73DA4  EF82              mov.l   r8, r2
  FFF73DA6  7F8F              smovf
  FFF73DA8  EF61              mov.l   r6, r1
  FFF73DAA  3F6A05            rtsd    #14h, r6-r10
