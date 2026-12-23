; ============================================================================
; Function: sub_FFF7A5B1
; Address:  0xFFF7A5B1 - 0xFFF7A5BE (size=13 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF72563 (sub_FFF7254A) [Code_Near_Call]
;   <- 0xFFF725D1 (sub_FFF725A8) [Code_Near_Call]
;   <- 0xFFF7375C (sub_FFF736DD) [Code_Near_Call]
;   <- 0xFFF73982 (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF73A64 (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF748D1 (sub_FFF748B9) [Code_Near_Call]
;   <- 0xFFF7499D (sub_FFF748B9) [Code_Near_Call]
;   <- 0xFFF74BDC (sub_FFF74BA4) [Code_Near_Call]
;   <- 0xFFF75706 (sub_FFF7563D) [Code_Near_Call]
;   <- 0xFFF762F7 (sub_FFF762B6) [Code_Near_Call]
;   <- 0xFFF766DF (sub_FFF76584) [Code_Near_Call]
;   <- 0xFFF77EF2 (sub_FFF77EE7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A898 (sub_FFF7A898) [Code_Near_Call]
; ============================================================================

sub_FFF7A5B1:
  ; XREF IN: 0xFFF72563(Code_Near_Call), 0xFFF725D1(Code_Near_Call), 0xFFF7375C(Code_Near_Call), 0xFFF73982(Code_Near_Call), 0xFFF73A64(Code_Near_Call), 0xFFF748D1(Code_Near_Call), 0xFFF7499D(Code_Near_Call), 0xFFF74BDC(Code_Near_Call), ... (+4)
  FFF7A5B1  05E70200          bsr.a   sub_FFF7A898  ; XREF OUT: 0xFFF7A898:sub_FFF7A898
  FFF7A5B5  7501FF            cmp     #-1, r1
  FFF7A5B8  FCDB10            sceq.l  r1
  FFF7A5BB  7E11              neg     r1
  FFF7A5BD  02                rts
