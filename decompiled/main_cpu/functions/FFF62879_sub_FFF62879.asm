; ============================================================================
; Function: sub_FFF62879
; Address:  0xFFF62879 - 0xFFF628A3 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF647A7 (sub_FFF64771) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Jump]
; ============================================================================

sub_FFF62879:
  ; XREF IN: 0xFFF647A7(Code_Near_Call)
  FFF62879  6E68              pushm   r6-r8
  FFF6287B  EF17              mov.l   r1, r7
  FFF6287D  FB12081A0000      mov.l   #byte_1A08, r1  ; XREF OUT: 0x00001A08:byte_1A08
  FFF62883  EF36              mov.l   r3, r6
  FFF62885  EF28              mov.l   r2, r8
  FFF62887  0573A5FF          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF6288B  FB32081A0000      mov.l   #byte_1A08, r3  ; XREF OUT: 0x00001A08:byte_1A08
  FFF62891  A0BE              mov.l   r6, 0Ch[r3]
  FFF62893  EF71              mov.l   r7, r1
  FFF62895  EF82              mov.l   r8, r2
  FFF62897  0546EBFF          bsr.a   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF6289B  754244            mov.l   #44h, r2 ; 'D'
  FFF6289E  6F68              popm    r6-r8
  FFF628A0  3877FF            bra.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
