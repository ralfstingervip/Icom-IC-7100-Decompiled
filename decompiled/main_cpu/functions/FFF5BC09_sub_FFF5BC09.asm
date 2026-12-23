; ============================================================================
; Function: sub_FFF5BC09
; Address:  0xFFF5BC09 - 0xFFF5BC41 (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5B13C (sub_FFF5B00E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5C0D7 (sub_FFF5C0D7) [Code_Near_Call]
;   -> 0xFFF5C10A (sub_FFF5C10A) [Code_Near_Call]
; ============================================================================

sub_FFF5BC09:
  ; XREF IN: 0xFFF5B13C(Code_Near_Call)
  FFF5BC09  6E68              pushm   r6-r8
  FFF5BC0B  EF28              mov.l   r2, r8
  FFF5BC0D  FB2260D10000      mov.l   #byte_D160, r2  ; XREF OUT: 0x0000D160:byte_D160
  FFF5BC13  5B33              movu.b  r3, r3
  FFF5BC15  FEC325            movu.b  [r3, r2], r5
  FFF5BC18  5B44              movu.b  r4, r4
  FFF5BC1A  4B45              add     r4, r5
  FFF5BC1C  EF17              mov.l   r1, r7
  FFF5BC1E  6601              mov.l   #0, r1
  FFF5BC20  755564            cmp     #64h, r5 ; 'd'
  FFF5BC23  221B              bgeu.b  loc_FFF5BC3E  ; XREF OUT: 0xFFF5BC3E:loc_FFF5BC3E
  FFF5BC25  FB42FCD00000      mov.l   #byte_D0FC, r4  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5BC2B  FEC546            movu.b  [r5, r4], r6
  FFF5BC2E  EF61              mov.l   r6, r1
  FFF5BC30  39A704            bsr.w   sub_FFF5C0D7  ; XREF OUT: 0xFFF5C0D7:sub_FFF5C0D7
  FFF5BC33  E371              mov.l   r1, [r7]
  FFF5BC35  EF61              mov.l   r6, r1
  FFF5BC37  39D304            bsr.w   sub_FFF5C10A  ; XREF OUT: 0xFFF5C10A:sub_FFF5C10A
  FFF5BC3A  E381              mov.l   r1, [r8]
  FFF5BC3C  6611              mov.l   #1, r1
loc_FFF5BC3E:
  ; XREF IN: 0xFFF5BC23(Code_Near_Jump)
  FFF5BC3E  3F6803            rtsd    #0Ch, r6-r8
