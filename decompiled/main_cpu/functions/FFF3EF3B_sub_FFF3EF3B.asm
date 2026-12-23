; ============================================================================
; Function: sub_FFF3EF3B
; Address:  0xFFF3EF3B - 0xFFF3EF52 (size=23 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF3EBCC (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF3EC15 (sub_FFF3EBF0) [Code_Near_Call]
;   <- 0xFFF3EC85 (sub_FFF3EC46) [Code_Near_Call]
;   <- 0xFFF3EED1 (sub_FFF3EEC4) [Code_Near_Jump]
;   <- 0xFFF3EEE3 (sub_FFF3EED3) [Code_Near_Jump]
;   <- 0xFFF3EEF6 (sub_FFF3EEE5) [Code_Near_Jump]
;   <- 0xFFF3EEFD (sub_FFF3EEF8) [Code_Near_Jump]
;   <- 0xFFF3EF07 (sub_FFF3EFC1) [Code_Near_Jump]
;   <- 0xFFF3EF13 (sub_FFF3EF09) [Code_Near_Jump]
;   <- 0xFFF3F899 (sub_FFF3F790) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3F28A (sub_FFF3F28A) [Code_Near_Call]
;   -> 0xFFF3F511 (sub_FFF3F511) [Code_Near_Call]
; ============================================================================

sub_FFF3EF3B:
  ; XREF IN: 0xFFF3EBCC(Code_Near_Call), 0xFFF3EC15(Code_Near_Call), 0xFFF3EC85(Code_Near_Call), 0xFFF3EED1(Code_Near_Jump), 0xFFF3EEE3(Code_Near_Jump), 0xFFF3EEF6(Code_Near_Jump), 0xFFF3EEFD(Code_Near_Jump), 0xFFF3EF07(Code_Near_Jump), ... (+2)
  FFF3EF3B  5B11              movu.b  r1, r1
  FFF3EF3D  394D03            bsr.w   sub_FFF3F28A  ; XREF OUT: 0xFFF3F28A:sub_FFF3F28A
  FFF3EF40  39D105            bsr.w   sub_FFF3F511  ; XREF OUT: 0xFFF3F511:sub_FFF3F511
  FFF3EF43  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3EF49  5845              movu.b  [r4], r5
  FFF3EF4B  7635F000          or      #0F0h, r5
  FFF3EF4F  C345              mov.b   r5, [r4]
  FFF3EF51  02                rts
