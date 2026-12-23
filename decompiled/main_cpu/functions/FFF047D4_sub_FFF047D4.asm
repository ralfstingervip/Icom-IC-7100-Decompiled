; ============================================================================
; Function: sub_FFF047D4
; Address:  0xFFF047D4 - 0xFFF047E9 (size=21 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF03D15 (sub_FFF03CF4) [Code_Near_Jump]
;   <- 0xFFF03D40 (sub_FFF03D18) [Code_Near_Call]
;   <- 0xFFF03ED7 (sub_FFF03E32) [Code_Near_Call]
;   <- 0xFFF04042 (sub_FFF04002) [Code_Near_Jump]
;   <- 0xFFF041D0 (sub_FFF04093) [Code_Near_Call]
;   <- 0xFFF041FE (sub_FFF041D6) [Code_Near_Jump]
;   <- 0xFFF04276 (sub_FFF0423A) [Code_Near_Call]
;   <- 0xFFF04353 (sub_FFF042B4) [Code_Near_Call]
;   <- 0xFFF046AC (sub_FFF04637) [Code_Near_Call]
;   <- 0xFFF04783 (sub_FFF0474E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF04829 (sub_FFF04829) [Code_Near_Call]
; ============================================================================

sub_FFF047D4:
  ; XREF IN: 0xFFF03D15(Code_Near_Jump), 0xFFF03D40(Code_Near_Call), 0xFFF03ED7(Code_Near_Call), 0xFFF04042(Code_Near_Jump), 0xFFF041D0(Code_Near_Call), 0xFFF041FE(Code_Near_Jump), 0xFFF04276(Code_Near_Call), 0xFFF04353(Code_Near_Call), ... (+2)
  FFF047D4  FB32102C0000      mov.l   #byte_2C10, r3  ; XREF OUT: 0x00002C10:byte_2C10
  FFF047DA  B1BD              movu.b  7[r3], r5
  FFF047DC  B334              movu.b  0Ch[r3], r4
  FFF047DE  6215              add     #1, r5
  FFF047E0  4B54              add     r5, r4
  FFF047E2  81BD              mov.b   r5, 7[r3]
  FFF047E4  5B41              movu.b  r4, r1
  FFF047E6  394300            bsr.w   sub_FFF04829  ; XREF OUT: 0xFFF04829:sub_FFF04829
