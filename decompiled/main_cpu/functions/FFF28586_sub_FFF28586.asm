; ============================================================================
; Function: sub_FFF28586
; Address:  0xFFF28586 - 0xFFF285C4 (size=65 bytes, chunks=2)
; Callers (9):
;   <- 0xFFF1BA91 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BAE0 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1C1C1 (sub_FFF1C175) [Code_Near_Call]
;   <- 0xFFF1C1E8 (sub_FFF1C175) [Code_Near_Call]
;   <- 0xFFF1C20A (sub_FFF1C175) [Code_Near_Call]
;   <- 0xFFF1C22C (sub_FFF1C175) [Code_Near_Call]
;   <- 0xFFF285E6 (sub_FFF285D7) [Code_Near_Jump]
;   <- 0xFFF285F9 (sub_FFF285D7) [Code_Near_Jump]
;   <- 0xFFF28748 (sub_FFF2873B) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF28586..0xFFF285C4 ---
sub_FFF28586:
  ; XREF IN: 0xFFF1BA91(Code_Near_Call), 0xFFF1BAE0(Code_Near_Call), 0xFFF1C1C1(Code_Near_Call), 0xFFF1C1E8(Code_Near_Call), 0xFFF1C20A(Code_Near_Call), 0xFFF1C22C(Code_Near_Call), 0xFFF28748(Code_Near_Jump)
  FFF28586  6E67              pushm   r6-r7
  FFF28588  FB62FAB10000      mov.l   #byte_B1FA, r6  ; XREF OUT: 0x0000B1FA:byte_B1FA
  FFF2858E  FB721AB20000      mov.l   #byte_B21A, r7  ; XREF OUT: 0x0000B21A:byte_B21A
  FFF28594  F8641D            mov.b   #1Dh, [r6]
  FFF28597  8769              mov.b   r1, 1Dh[r6]
  FFF28599  87E2              mov.b   r2, 1Eh[r6]
  FFF2859B  3CEF00            mov.b   #0, 1Fh[r6]
  FFF2859E  EF71              mov.l   r7, r1
  FFF285A0  754342            mov.l   #42h, r3 ; 'B'
  FFF285A3  754220            mov.l   #20h, r2 ; ' '
  FFF285A6  7F88              sstr.b
  FFF285A8  FB42FFAE0000      mov.l   #byte_AEFF, r4  ; XREF OUT: 0x0000AEFF:byte_AEFF
  FFF285AE  5845              movu.b  [r4], r5
  FFF285B0  6015              sub     #1, r5
  FFF285B2  61D5              cmp     #0Dh, r5
  FFF285B4  2505              bleu.b  loc_FFF285B9  ; XREF OUT: 0xFFF285B9:loc_FFF285B9
  FFF285B6  388201            bra.w   loc_FFF28738  ; XREF OUT: 0xFFF28738:loc_FFF28738
loc_FFF285B9:
  ; XREF IN: 0xFFF285B4(Code_Near_Jump)
  FFF285B9  FBE224FBF9FF      mov.l   #unk_FFF9FB24, r14  ; XREF OUT: 0xFFF9FB24:unk_FFF9FB24
  FFF285BF  FE55EE            mov.w   [r5, r14], r14
  FFF285C2  7F4E              bra.l   r14
; --- Chunk 0xFFF28738..0xFFF2873B ---
loc_FFF28738:
  ; XREF IN: 0xFFF285B6(Code_Near_Jump), 0xFFF285E6(Code_Near_Jump), 0xFFF285F9(Code_Near_Jump)
  FFF28738  3F6702            rtsd    #8, r6-r7
