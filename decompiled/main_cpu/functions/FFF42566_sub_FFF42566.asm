; ============================================================================
; Function: sub_FFF42566
; Address:  0xFFF42566 - 0xFFF42595 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF42485 (sub_FFF423C3) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0E61E (sub_FFF0E61E) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Jump]
; ============================================================================

sub_FFF42566:
  ; XREF IN: 0xFFF42485(Code_Near_Call)
  FFF42566  7EA6              push.l  r6
  FFF42568  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF4256E  F84400            mov.b   #0, [r4]
  FFF42571  05A1C4FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF42575  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4257B  595232            movu.b  32h[r5], r2
  FFF4257E  595633            movu.b  33h[r5], r6
  FFF42581  6432              and     #3, r2
  FFF42583  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF42589  0595C0FC          bsr.a   sub_FFF0E61E  ; XREF OUT: 0xFFF0E61E:sub_FFF0E61E
  FFF4258D  C316              mov.b   r6, [r1]
  FFF4258F  7EB6              pop     r6
  FFF42591  0467C9FF          bra.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
