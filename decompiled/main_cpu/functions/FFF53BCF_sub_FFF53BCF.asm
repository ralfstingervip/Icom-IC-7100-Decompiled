; ============================================================================
; Function: sub_FFF53BCF
; Address:  0xFFF53BCF - 0xFFF53C1C (size=77 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4BC0E (sub_FFF4BB9C) [Code_Near_Call]
;   <- 0xFFF4C5B1 (sub_FFF4C53A) [Code_Near_Call]
;   <- 0xFFF53324 (sub_FFF532AD) [Code_Near_Call]
;   <- 0xFFF56A61 (sub_FFF569C3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF53BCF:
  ; XREF IN: 0xFFF4BC0E(Code_Near_Call), 0xFFF4C5B1(Code_Near_Call), 0xFFF53324(Code_Near_Call), 0xFFF56A61(Code_Near_Call)
  FFF53BCF  FBF2ECEB0000      mov.l   #byte_EBEC, r15  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53BD5  58F5              movu.b  [r15], r5
  FFF53BD7  EF14              mov.l   r1, r4
  FFF53BD9  CBF2F405          mov.b   r2, 5F4h[r15]
  FFF53BDD  6105              cmp     #0, r5
  FFF53BDF  10                beq.s   loc_FFF53BE7  ; XREF OUT: 0xFFF53BE7:loc_FFF53BE7
  FFF53BE0  6015              sub     #1, r5
  FFF53BE2  CBF59305          mov.b   r5, 593h[r15]
  FFF53BE6  0E                bra.s   loc_FFF53BEC  ; XREF OUT: 0xFFF53BEC:loc_FFF53BEC
loc_FFF53BE7:
  ; XREF IN: 0xFFF53BDF(Code_Near_Jump)
  FFF53BE7  FAF4930500        mov.b   #0, 593h[r15]
loc_FFF53BEC:
  ; XREF IN: 0xFFF53BE6(Code_Near_Jump)
  FFF53BEC  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53BF2  6683              mov.l   #8, r3
  FFF53BF4  EF42              mov.l   r4, r2
  FFF53BF6  7F8F              smovf
  FFF53BF8  FB12CEF10000      mov.l   #byte_F1CE, r1  ; XREF OUT: 0x0000F1CE:byte_F1CE
  FFF53BFE  754310            mov.l   #10h, r3
  FFF53C01  754220            mov.l   #20h, r2 ; ' '
  FFF53C04  7F88              sstr.b
  FFF53C06  FB52ECEB0000      mov.l   #byte_EBEC, r5  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53C0C  F257F305          bset    #7, 5F3h[r5].b
  FFF53C10  FA54F20501        mov.b   #1, 5F2h[r5]
  FFF53C15  7541A8            mov.l   #-58h, r1
  FFF53C18  04D584FE          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
