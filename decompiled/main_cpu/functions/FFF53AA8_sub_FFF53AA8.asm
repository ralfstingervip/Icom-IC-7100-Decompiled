; ============================================================================
; Function: sub_FFF53AA8
; Address:  0xFFF53AA8 - 0xFFF53ACE (size=38 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3480A (sub_FFF347FE) [Code_Near_Call]
;   <- 0xFFF34824 (sub_FFF34818) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF53A1D (sub_FFF53A1D) [Code_Near_Call]
;   -> 0xFFF5AF1B (sub_FFF5AF1B) [Code_Near_Call]
;   -> 0xFFF54024 (sub_FFF54024) [Code_Near_Call]
;   -> 0xFFF53FC6 (sub_FFF53FC6) [Code_Near_Jump]
; ============================================================================

sub_FFF53AA8:
  ; XREF IN: 0xFFF3480A(Code_Near_Call), 0xFFF34824(Code_Near_Call)
  FFF53AA8  7EA6              push.l  r6
  FFF53AAA  FB627FF10000      mov.l   #byte_F17F, r6  ; XREF OUT: 0x0000F17F:byte_F17F
  FFF53AB0  5862              movu.b  [r6], r2
  FFF53AB2  596145            movu.b  45h[r6], r1
  FFF53AB5  3968FF            bsr.w   sub_FFF53A1D  ; XREF OUT: 0xFFF53A1D:sub_FFF53A1D
  FFF53AB8  C361              mov.b   r1, [r6]
  FFF53ABA  05617400          bsr.a   sub_FFF5AF1B  ; XREF OUT: 0xFFF5AF1B:sub_FFF5AF1B
  FFF53ABE  5862              movu.b  [r6], r2
  FFF53AC0  FB12C0F10000      mov.l   #byte_F1C0, r1  ; XREF OUT: 0x0000F1C0:byte_F1C0
  FFF53AC6  395E05            bsr.w   sub_FFF54024  ; XREF OUT: 0xFFF54024:sub_FFF54024
  FFF53AC9  7EB6              pop     r6
  FFF53ACB  38FB04            bra.w   sub_FFF53FC6  ; XREF OUT: 0xFFF53FC6:sub_FFF53FC6
