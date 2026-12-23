; ============================================================================
; Function: sub_FFF2AE7B
; Address:  0xFFF2AE7B - 0xFFF2AED9 (size=94 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF2A8D9 (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2AEEC (sub_FFF2AF18) [Code_Near_Call]
;   <- 0xFFF2AF12 (sub_FFF2AEF1) [Code_Near_Call]
;   <- 0xFFF2D206 (sub_FFF2D1AC) [Code_Near_Call]
;   <- 0xFFF3FAC2 (sub_FFF3F9EA) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF2B285 (sub_FFF2B285) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF2AFBF (sub_FFF2AFBF) [Code_Near_Call]
;   -> 0xFFF2AFF0 (sub_FFF2AFF0) [Code_Near_Call]
;   -> 0xFFF2B021 (sub_FFF2B021) [Code_Near_Jump]
; ============================================================================

sub_FFF2AE7B:
  ; XREF IN: 0xFFF2A8D9(Code_Near_Call), 0xFFF2AEEC(Code_Near_Call), 0xFFF2AF12(Code_Near_Call), 0xFFF2D206(Code_Near_Call), 0xFFF3FAC2(Code_Near_Call)
  FFF2AE7B  6E6A              pushm   r6-r10
  FFF2AE7D  EF38              mov.l   r3, r8
  FFF2AE7F  5B26              movu.b  r2, r6
  FFF2AE81  FB32A6D50000      mov.l   #byte_D5A6, r3  ; XREF OUT: 0x0000D5A6:byte_D5A6
  FFF2AE87  5B17              movu.b  r1, r7
  FFF2AE89  EF49              mov.l   r4, r9
  FFF2AE8B  590A18            movu.b  arg_0[sp], r10
  FFF2AE8E  4436              cmp     [r3], r6
  FFF2AE90  2119              bne.b   loc_FFF2AEA9  ; XREF OUT: 0xFFF2AEA9:loc_FFF2AEA9
  FFF2AE92  FB32A7D50000      mov.l   #byte_D5A7, r3  ; XREF OUT: 0x0000D5A7:byte_D5A7
  FFF2AE98  4437              cmp     [r3], r7
  FFF2AE9A  210F              bne.b   loc_FFF2AEA9  ; XREF OUT: 0xFFF2AEA9:loc_FFF2AEA9
  FFF2AE9C  FB124DD50000      mov.l   #byte_D54D, r1  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF2AEA2  754359            mov.l   #59h, r3 ; 'Y'
  FFF2AEA5  EF82              mov.l   r8, r2
  FFF2AEA7  7F8F              smovf
loc_FFF2AEA9:
  ; XREF IN: 0xFFF2AE90(Code_Near_Jump), 0xFFF2AE9A(Code_Near_Jump)
  FFF2AEA9  EF71              mov.l   r7, r1
  FFF2AEAB  EF62              mov.l   r6, r2
  FFF2AEAD  39D803            bsr.w   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
  FFF2AEB0  754359            mov.l   #59h, r3 ; 'Y'
  FFF2AEB3  EF82              mov.l   r8, r2
  FFF2AEB5  0598C6FE          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF2AEB9  EF71              mov.l   r7, r1
  FFF2AEBB  EF62              mov.l   r6, r2
  FFF2AEBD  5B93              movu.b  r9, r3
  FFF2AEBF  390001            bsr.w   sub_FFF2AFBF  ; XREF OUT: 0xFFF2AFBF:sub_FFF2AFBF
  FFF2AEC2  EF71              mov.l   r7, r1
  FFF2AEC4  EF62              mov.l   r6, r2
  FFF2AEC6  EFA3              mov.l   r10, r3
  FFF2AEC8  392801            bsr.w   sub_FFF2AFF0  ; XREF OUT: 0xFFF2AFF0:sub_FFF2AFF0
  FFF2AECB  598305            movu.b  5[r8], r3
  FFF2AECE  EF71              mov.l   r7, r1
  FFF2AED0  64F3              and     #0Fh, r3
  FFF2AED2  EF62              mov.l   r6, r2
  FFF2AED4  6F6A              popm    r6-r10
  FFF2AED6  384B01            bra.w   sub_FFF2B021  ; XREF OUT: 0xFFF2B021:sub_FFF2B021
