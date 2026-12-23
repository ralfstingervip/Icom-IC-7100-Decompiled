; ============================================================================
; Function: sub_FFF32966
; Address:  0xFFF32966 - 0xFFF329EA (size=132 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF26F21 (sub_FFF26F21) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; ============================================================================

sub_FFF32966:
  ; XREF IN: 0xFFF817E4(Data_Offset)
  FFF32966  7EA6              push.l  r6
  FFF32968  FB62FAB10000      mov.l   #byte_B1FA, r6  ; XREF OUT: 0x0000B1FA:byte_B1FA
  FFF3296E  F86415            mov.b   #15h, [r6]
  FFF32971  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF32977  754314            mov.l   #14h, r3
  FFF3297A  754220            mov.l   #20h, r2 ; ' '
  FFF3297D  7F88              sstr.b
  FFF3297F  FBF2D9C00000      mov.l   #byte_C0D9, r15  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF32985  59F332            movu.b  32h[r15], r3
  FFF32988  FB42FBB10000      mov.l   #byte_B1FB, r4  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF3298E  713530            add     #30h, r3, r5 ; '0'
  FFF32991  F8494D28          mov.w   #284Dh, [r4]
  FFF32995  80C5              mov.b   r5, 2[r4]
  FFF32997  5CF5              movu.w  [r15], r5
  FFF32999  3C4329            mov.b   #29h, 3[r4] ; ')'
  FFF3299C  7152DB            add     #-25h, r5, r2
  FFF3299F  FB1217B20000      mov.l   #byte_B217, r1  ; XREF OUT: 0x0000B217:byte_B217
  FFF329A5  5F22              movu.w  r2, r2
  FFF329A7  3910BD            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF329AA  6615              mov.l   #1, r5
  FFF329AC  FBF2D9C00000      mov.l   #byte_C0D9, r15  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF329B2  87ED              mov.b   r5, 1Fh[r6]
  FFF329B4  C76520            mov.b   r5, 20h[r6]
  FFF329B7  59F532            movu.b  32h[r15], r5
  FFF329BA  FB221BBE0000      mov.l   #byte_BE1B, r2  ; XREF OUT: 0x0000BE1B:byte_BE1B
  FFF329C0  6015              sub     #1, r5
  FFF329C2  751546            mul     #46h, r5 ; 'F'
  FFF329C5  FB121BB20000      mov.l   #byte_B21B, r1  ; XREF OUT: 0x0000B21B:byte_B21B
  FFF329CB  4B52              add     r5, r2
  FFF329CD  754346            mov.l   #46h, r3 ; 'F'
  FFF329D0  7F8F              smovf
  FFF329D2  FB1261B20000      mov.l   #byte_B261, r1  ; XREF OUT: 0x0000B261:byte_B261
  FFF329D8  054945FF          bsr.a   sub_FFF26F21  ; XREF OUT: 0xFFF26F21:sub_FFF26F21
  FFF329DC  FB2265B20000      mov.l   #byte_B265, r2  ; XREF OUT: 0x0000B265:byte_B265
  FFF329E2  6601              mov.l   #0, r1
  FFF329E4  7EB6              pop     r6
  FFF329E6  043926FF          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
