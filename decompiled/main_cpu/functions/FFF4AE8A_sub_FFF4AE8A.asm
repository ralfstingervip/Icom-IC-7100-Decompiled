; ============================================================================
; Function: sub_FFF4AE8A
; Address:  0xFFF4AE8A - 0xFFF4AEBE (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4AD3C (sub_FFF4ACA0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4AD74 (sub_FFF4AD74) [Code_Near_Call]
;   -> 0xFFF4ADB8 (sub_FFF4ADB8) [Code_Near_Call]
;   -> 0xFFF4AF54 (sub_FFF4AF54) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9EE00: '$GPGLL,'
;   0xFFF9EE08: '000000.00,A,A'
; ============================================================================

sub_FFF4AE8A:
  ; XREF IN: 0xFFF4AD3C(Code_Near_Call)
  FFF4AE8A  6E67              pushm   r6-r7
  FFF4AE8C  FB2200EEF9FF      mov.l   #aGpgll, r2; "$GPGLL,"  ; XREF OUT: 0xFFF9EE00:aGpgll
  FFF4AE92  6673              mov.l   #7, r3
  FFF4AE94  EF16              mov.l   r1, r6
  FFF4AE96  EF17              mov.l   r1, r7
  FFF4AE98  7F8F              smovf
  FFF4AE9A  716107            add     #7, r6, r1
  FFF4AE9D  39D7FE            bsr.w   sub_FFF4AD74  ; XREF OUT: 0xFFF4AD74:sub_FFF4AD74
  FFF4AEA0  3918FF            bsr.w   sub_FFF4ADB8  ; XREF OUT: 0xFFF4ADB8:sub_FFF4ADB8
  FFF4AEA3  FB2208EEF9FF      mov.l   #a00000000AA, r2; "000000.00,A,A"  ; XREF OUT: 0xFFF9EE08:a00000000AA
  FFF4AEA9  66D3              mov.l   #0Dh, r3
  FFF4AEAB  EF16              mov.l   r1, r6
  FFF4AEAD  7F8F              smovf
  FFF4AEAF  71610D            add     #0Dh, r6, r1
  FFF4AEB2  EF72              mov.l   r7, r2
  FFF4AEB4  39A000            bsr.w   sub_FFF4AF54  ; XREF OUT: 0xFFF4AF54:sub_FFF4AF54
  FFF4AEB7  4371              sub     r7, r1
  FFF4AEB9  5B11              movu.b  r1, r1
  FFF4AEBB  3F6702            rtsd    #8, r6-r7
