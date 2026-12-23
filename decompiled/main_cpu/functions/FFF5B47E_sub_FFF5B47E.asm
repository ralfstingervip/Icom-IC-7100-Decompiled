; ============================================================================
; Function: sub_FFF5B47E
; Address:  0xFFF5B47E - 0xFFF5B49D (size=31 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5B0E3 (sub_FFF5B00E) [Code_Near_Call]
;   <- 0xFFF5B0E9 (sub_FFF5B00E) [Code_Near_Call]
; ============================================================================

sub_FFF5B47E:
  ; XREF IN: 0xFFF5B0E3(Code_Near_Call), 0xFFF5B0E9(Code_Near_Call)
  FFF5B47E  EC13              mov.l   [r1], r3
  FFF5B480  FB2EA08601        mov.l   #byte_186A0, r2  ; XREF OUT: 0x000186A0:byte_186A0
  FFF5B485  EF34              mov.l   r3, r4
  FFF5B487  EF35              mov.l   r3, r5
  FFF5B489  FC2324            div     r2, r4
  FFF5B48C  FC2325            div     r2, r5
  FFF5B48F  771460EA00        mul     #0EA60h, r4
  FFF5B494  4F25              mul     r2, r5
  FFF5B496  4353              sub     r5, r3
  FFF5B498  4B34              add     r3, r4
  FFF5B49A  E314              mov.l   r4, [r1]
  FFF5B49C  02                rts
