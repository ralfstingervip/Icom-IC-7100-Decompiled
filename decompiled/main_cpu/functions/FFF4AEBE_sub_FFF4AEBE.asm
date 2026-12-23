; ============================================================================
; Function: sub_FFF4AEBE
; Address:  0xFFF4AEBE - 0xFFF4AF12 (size=84 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4AD54 (sub_FFF4ACA0) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4AD74 (sub_FFF4AD74) [Code_Near_Call]
;   -> 0xFFF4ADB8 (sub_FFF4ADB8) [Code_Near_Call]
;   -> 0xFFF4AE0A (sub_FFF4AE0A) [Code_Near_Call]
;   -> 0xFFF4AF54 (sub_FFF4AF54) [Code_Near_Call]
; Strings referenced (4):
;   0xFFF9EE16: '$GPGGA,'
;   0xFFF9EE1E: '000000.00,'
;   0xFFF9EE29: '1,3,0.0,'
;   0xFFF9EE32: 'M,,M,,'
; ============================================================================

sub_FFF4AEBE:
  ; XREF IN: 0xFFF4AD54(Code_Near_Call)
  FFF4AEBE  6E68              pushm   r6-r8
  FFF4AEC0  FB2216EEF9FF      mov.l   #aGpgga, r2; "$GPGGA,"  ; XREF OUT: 0xFFF9EE16:aGpgga
  FFF4AEC6  6673              mov.l   #7, r3
  FFF4AEC8  EF16              mov.l   r1, r6
  FFF4AECA  EF18              mov.l   r1, r8
  FFF4AECC  7F8F              smovf
  FFF4AECE  6276              add     #7, r6
  FFF4AED0  FB221EEEF9FF      mov.l   #a00000000, r2; "000000.00,"  ; XREF OUT: 0xFFF9EE1E:a00000000
  FFF4AED6  66A3              mov.l   #0Ah, r3
  FFF4AED8  EF61              mov.l   r6, r1
  FFF4AEDA  7F8F              smovf
  FFF4AEDC  71610A            add     #0Ah, r6, r1
  FFF4AEDF  3995FE            bsr.w   sub_FFF4AD74  ; XREF OUT: 0xFFF4AD74:sub_FFF4AD74
  FFF4AEE2  39D6FE            bsr.w   sub_FFF4ADB8  ; XREF OUT: 0xFFF4ADB8:sub_FFF4ADB8
  FFF4AEE5  FB2229EEF9FF      mov.l   #a1300, r2; "1,3,0.0,"  ; XREF OUT: 0xFFF9EE29:a1300
  FFF4AEEB  6683              mov.l   #8, r3
  FFF4AEED  EF17              mov.l   r1, r7
  FFF4AEEF  7F8F              smovf
  FFF4AEF1  717108            add     #8, r7, r1
  FFF4AEF4  3916FF            bsr.w   sub_FFF4AE0A  ; XREF OUT: 0xFFF4AE0A:sub_FFF4AE0A
  FFF4AEF7  FB2232EEF9FF      mov.l   #aMM, r2; "M,,M,,"  ; XREF OUT: 0xFFF9EE32:aMM
  FFF4AEFD  6663              mov.l   #6, r3
  FFF4AEFF  EF16              mov.l   r1, r6
  FFF4AF01  7F8F              smovf
  FFF4AF03  716106            add     #6, r6, r1
  FFF4AF06  EF82              mov.l   r8, r2
  FFF4AF08  394C00            bsr.w   sub_FFF4AF54  ; XREF OUT: 0xFFF4AF54:sub_FFF4AF54
  FFF4AF0B  4381              sub     r8, r1
  FFF4AF0D  5B11              movu.b  r1, r1
  FFF4AF0F  3F6803            rtsd    #0Ch, r6-r8
