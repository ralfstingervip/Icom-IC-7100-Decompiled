; ============================================================================
; Function: sub_FFF490CD
; Address:  0xFFF490CD - 0xFFF490EB (size=30 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4923A (sub_FFF46DA1) [Code_Near_Call]
;   <- 0xFFF4925E (sub_FFF46DA1) [Code_Near_Call]
;   <- 0xFFF4927F (sub_FFF46DA1) [Code_Near_Call]
;   <- 0xFFF4929A (sub_FFF46DA1) [Code_Near_Call]
; ============================================================================

sub_FFF490CD:
  ; XREF IN: 0xFFF4923A(Code_Near_Call), 0xFFF4925E(Code_Near_Call), 0xFFF4927F(Code_Near_Call), 0xFFF4929A(Code_Near_Call)
  FFF490CD  6603              mov.l   #0, r3
  FFF490CF  2E15              bra.b   loc_FFF490E4  ; XREF OUT: 0xFFF490E4:loc_FFF490E4
loc_FFF490D1:
  ; XREF IN: 0xFFF490E8(Code_Near_Jump)
  FFF490D1  5B33              movu.b  r3, r3
  FFF490D3  FF2413            add     r1, r3, r4
  FFF490D6  5845              movu.b  [r4], r5
  FFF490D8  755520            cmp     #20h, r5 ; ' '
  FFF490DB  210F              bne.b   loc_FFF490EA  ; XREF OUT: 0xFFF490EA:loc_FFF490EA
  FFF490DD  F84430            mov.b   #30h, [r4] ; '0'
  FFF490E0  6213              add     #1, r3
  FFF490E2  6012              sub     #1, r2
loc_FFF490E4:
  ; XREF IN: 0xFFF490CF(Code_Near_Jump)
  FFF490E4  5B22              movu.b  r2, r2
  FFF490E6  6102              cmp     #0, r2
  FFF490E8  21E9              bne.b   loc_FFF490D1  ; XREF OUT: 0xFFF490D1:loc_FFF490D1
loc_FFF490EA:
  ; XREF IN: 0xFFF490DB(Code_Near_Jump)
  FFF490EA  02                rts
