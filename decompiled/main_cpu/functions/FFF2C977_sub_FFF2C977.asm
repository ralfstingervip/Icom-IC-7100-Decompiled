; ============================================================================
; Function: sub_FFF2C977
; Address:  0xFFF2C977 - 0xFFF2C9AD (size=54 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38D15 (sub_FFF38D0B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2B808 (sub_FFF2B808) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF2C977:
  ; XREF IN: 0xFFF38D15(Code_Near_Call)
  FFF2C977  7EA6              push.l  r6
  FFF2C979  5B16              movu.b  r1, r6
  FFF2C97B  398DEE            bsr.w   sub_FFF2B808  ; XREF OUT: 0xFFF2B808:sub_FFF2B808
  FFF2C97E  7265A800          add     #0A8h, r6, r5
  FFF2C982  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF2C988  D345              mov.w   r5, [r4]
  FFF2C98A  FB4252B10000      mov.l   #byte_B152, r4  ; XREF OUT: 0x0000B152:byte_B152
  FFF2C990  C346              mov.b   r6, [r4]
  FFF2C992  FB42ABC30000      mov.l   #byte_C3AB, r4  ; XREF OUT: 0x0000C3AB:byte_C3AB
  FFF2C998  6C16              shll    #1, r6
  FFF2C99A  FB3254B10000      mov.l   #byte_B154, r3  ; XREF OUT: 0x0000B154:byte_B154
  FFF2C9A0  4B64              add     r6, r4
  FFF2C9A2  D043              mov.w   [r4], [r3]
  FFF2C9A4  754126            mov.l   #26h, r1 ; '&'
  FFF2C9A7  7EB6              pop     r6
  FFF2C9A9  0444F700          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
