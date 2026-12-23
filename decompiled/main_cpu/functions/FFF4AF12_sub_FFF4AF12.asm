; ============================================================================
; Function: sub_FFF4AF12
; Address:  0xFFF4AF12 - 0xFFF4AF54 (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4AD6C (sub_FFF4ACA0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4AD74 (sub_FFF4AD74) [Code_Near_Call]
;   -> 0xFFF4ADB8 (sub_FFF4ADB8) [Code_Near_Call]
;   -> 0xFFF4AF54 (sub_FFF4AF54) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9EE39: '$GPRMC,'
;   0xFFF9EE41: '000000.00,A,'
;   0xFFF9EE4E: ',,,,,A'
; ============================================================================

sub_FFF4AF12:
  ; XREF IN: 0xFFF4AD6C(Code_Near_Call)
  FFF4AF12  6E67              pushm   r6-r7
  FFF4AF14  FB2239EEF9FF      mov.l   #aGprmc, r2; "$GPRMC,"  ; XREF OUT: 0xFFF9EE39:aGprmc
  FFF4AF1A  6673              mov.l   #7, r3
  FFF4AF1C  EF16              mov.l   r1, r6
  FFF4AF1E  EF17              mov.l   r1, r7
  FFF4AF20  7F8F              smovf
  FFF4AF22  6276              add     #7, r6
  FFF4AF24  FB2241EEF9FF      mov.l   #a00000000A, r2; "000000.00,A,"  ; XREF OUT: 0xFFF9EE41:a00000000A
  FFF4AF2A  66C3              mov.l   #0Ch, r3
  FFF4AF2C  EF61              mov.l   r6, r1
  FFF4AF2E  7F8F              smovf
  FFF4AF30  71610C            add     #0Ch, r6, r1
  FFF4AF33  3941FE            bsr.w   sub_FFF4AD74  ; XREF OUT: 0xFFF4AD74:sub_FFF4AD74
  FFF4AF36  3982FE            bsr.w   sub_FFF4ADB8  ; XREF OUT: 0xFFF4ADB8:sub_FFF4ADB8
  FFF4AF39  FB224EEEF9FF      mov.l   #aA_0, r2; ",,,,,A"  ; XREF OUT: 0xFFF9EE4E:aA_0
  FFF4AF3F  6663              mov.l   #6, r3
  FFF4AF41  EF16              mov.l   r1, r6
  FFF4AF43  7F8F              smovf
  FFF4AF45  716106            add     #6, r6, r1
  FFF4AF48  EF72              mov.l   r7, r2
  FFF4AF4A  390A00            bsr.w   sub_FFF4AF54  ; XREF OUT: 0xFFF4AF54:sub_FFF4AF54
  FFF4AF4D  4371              sub     r7, r1
  FFF4AF4F  5B11              movu.b  r1, r1
  FFF4AF51  3F6702            rtsd    #8, r6-r7
