; ============================================================================
; Function: sub_FFF57360
; Address:  0xFFF57360 - 0xFFF5739C (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59052 (sub_FFF59035) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF57201 (sub_FFF57201) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF5720E (sub_FFF5720E) [Code_Near_Call]
;   -> 0xFFF571F5 (sub_FFF571F5) [Code_Near_Call]
; ============================================================================

sub_FFF57360:
  ; XREF IN: 0xFFF59052(Code_Near_Call)
  FFF57360  6E67              pushm   r6-r7
  FFF57362  EF17              mov.l   r1, r7
  FFF57364  399DFE            bsr.w   sub_FFF57201  ; XREF OUT: 0xFFF57201:sub_FFF57201
  FFF57367  EF16              mov.l   r1, r6
  FFF57369  05EA1800          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF5736D  6101              cmp     #0, r1
  FFF5736F  2015              beq.b   loc_FFF57384  ; XREF OUT: 0xFFF57384:loc_FFF57384
  FFF57371  6211              add     #1, r1
  FFF57373  4716              cmp     r1, r6
  FFF57375  280F              bge.b   loc_FFF57384  ; XREF OUT: 0xFFF57384:loc_FFF57384
  FFF57377  5F75              movu.w  r7, r5
  FFF57379  4756              cmp     r5, r6
  FFF5737B  11                beq.s   loc_FFF57384  ; XREF OUT: 0xFFF57384:loc_FFF57384
  FFF5737C  4765              cmp     r6, r5
  FFF5737E  2816              bge.b   loc_FFF57394  ; XREF OUT: 0xFFF57394:loc_FFF57394
  FFF57380  6016              sub     #1, r6
  FFF57382  2E12              bra.b   loc_FFF57394  ; XREF OUT: 0xFFF57394:loc_FFF57394
loc_FFF57384:
  ; XREF IN: 0xFFF5736F(Code_Near_Jump), 0xFFF57375(Code_Near_Jump), 0xFFF5737B(Code_Near_Jump)
  FFF57384  FB1EFFFF00        mov.l   #byte_FFFF, r1  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF57389  3985FE            bsr.w   sub_FFF5720E  ; XREF OUT: 0xFFF5720E:sub_FFF5720E
  FFF5738C  6601              mov.l   #0, r1
  FFF5738E  3967FE            bsr.w   sub_FFF571F5  ; XREF OUT: 0xFFF571F5:sub_FFF571F5
  FFF57391  3F6702            rtsd    #8, r6-r7
loc_FFF57394:
  ; XREF IN: 0xFFF5737E(Code_Near_Jump), 0xFFF57382(Code_Near_Jump)
  FFF57394  5F61              movu.w  r6, r1
  FFF57396  3978FE            bsr.w   sub_FFF5720E  ; XREF OUT: 0xFFF5720E:sub_FFF5720E
  FFF57399  3F6702            rtsd    #8, r6-r7
