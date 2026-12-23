; ============================================================================
; Function: sub_FFF62F32
; Address:  0xFFF62F32 - 0xFFF62F42 (size=16 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF63A78 (sub_FFF639A5) [Code_Near_Call]
;   <- 0xFFF63B32 (sub_FFF63AAA) [Code_Near_Call]
;   <- 0xFFF6432A (sub_FFF641EA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF615DE (sub_FFF615DE) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
; ============================================================================

sub_FFF62F32:
  ; XREF IN: 0xFFF63A78(Code_Near_Call), 0xFFF63B32(Code_Near_Call), 0xFFF6432A(Code_Near_Call)
  FFF62F32  6040              sub     #4, sp
  FFF62F34  EF04              mov.l   sp, r4
  FFF62F36  05A8E6FF          bsr.a   sub_FFF615DE  ; XREF OUT: 0xFFF615DE:sub_FFF615DE
  FFF62F3A  754246            mov.l   #46h, r2 ; 'F'
  FFF62F3D  39DAF8            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF62F40  6701              rtsd    #1
