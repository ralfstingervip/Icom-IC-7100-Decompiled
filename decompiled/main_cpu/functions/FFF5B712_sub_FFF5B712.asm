; ============================================================================
; Function: sub_FFF5B712
; Address:  0xFFF5B712 - 0xFFF5B74F (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF54F71 (sub_FFF54F6F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5C07A (sub_FFF5C07A) [Code_Near_Jump]
; ============================================================================

sub_FFF5B712:
  ; XREF IN: 0xFFF54F71(Code_Near_Call)
  FFF5B712  FB121EFF0000      mov.l   #byte_FF1E, r1  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5B718  66D3              mov.l   #0Dh, r3
  FFF5B71A  7542FF            mov.l   #-1, r2
  FFF5B71D  7F88              sstr.b
  FFF5B71F  FB421EFF0000      mov.l   #byte_FF1E, r4  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5B725  3C4D00            mov.b   #0, 0Dh[r4]
  FFF5B728  FB12FCD00000      mov.l   #byte_D0FC, r1  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5B72E  754364            mov.l   #64h, r3 ; 'd'
  FFF5B731  7542FF            mov.l   #-1, r2
  FFF5B734  7F88              sstr.b
  FFF5B736  FB1260D10000      mov.l   #byte_D160, r1  ; XREF OUT: 0x0000D160:byte_D160
  FFF5B73C  75431B            mov.l   #1Bh, r3
  FFF5B73F  7542FF            mov.l   #-1, r2
  FFF5B742  7F88              sstr.b
  FFF5B744  FB12FCD00000      mov.l   #byte_D0FC, r1  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5B74A  6602              mov.l   #0, r2
  FFF5B74C  382E09            bra.w   sub_FFF5C07A  ; XREF OUT: 0xFFF5C07A:sub_FFF5C07A
