; ============================================================================
; Function: sub_FFF59EE6
; Address:  0xFFF59EE6 - 0xFFF59EF6 (size=16 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF5A2BA (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A3D1 (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A434 (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A4E8 (sub_FFF5A4AD) [Code_Near_Call]
;   <- 0xFFF5A54B (sub_FFF5A4AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59E9F (sub_FFF59E9F) [Code_Near_Call]
; ============================================================================

sub_FFF59EE6:
  ; XREF IN: 0xFFF5A2BA(Code_Near_Call), 0xFFF5A3D1(Code_Near_Call), 0xFFF5A434(Code_Near_Call), 0xFFF5A4E8(Code_Near_Call), 0xFFF5A54B(Code_Near_Call)
  FFF59EE6  71251C            add     #1Ch, r2, r5
  FFF59EE9  7EA5              push.l  r5
  FFF59EEB  712414            add     #14h, r2, r4
  FFF59EEE  71230C            add     #0Ch, r2, r3
  FFF59EF1  39AEFF            bsr.w   sub_FFF59E9F  ; XREF OUT: 0xFFF59E9F:sub_FFF59E9F
  FFF59EF4  6701              rtsd    #1
