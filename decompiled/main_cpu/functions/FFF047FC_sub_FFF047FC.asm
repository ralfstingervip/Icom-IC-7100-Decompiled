; ============================================================================
; Function: sub_FFF047FC
; Address:  0xFFF047FC - 0xFFF04812 (size=53 bytes, chunks=2)
; Callers (23):
;   <- 0xFFF03CE1 (sub_FFF03CDF) [Code_Near_Jump]
;   <- 0xFFF03D12 (sub_FFF03CF4) [Code_Near_Jump]
;   <- 0xFFF03DE7 (sub_FFF03D18) [Code_Near_Call]
;   <- 0xFFF03E0C (sub_FFF03DED) [Code_Near_Jump]
;   <- 0xFFF03E2A (sub_FFF03E0F) [Code_Near_Jump]
;   <- 0xFFF03E2F (sub_FFF03E2D) [Code_Near_Jump]
;   <- 0xFFF03EB6 (sub_FFF03E32) [Code_Near_Call]
;   <- 0xFFF03F0B (sub_FFF03EDD) [Code_Near_Jump]
;   <- 0xFFF03F4F (sub_FFF03F0E) [Code_Near_Jump]
;   <- 0xFFF03FFA (sub_FFF03F52) [Code_Near_Jump]
;   <- 0xFFF03FFF (sub_FFF03FFD) [Code_Near_Jump]
;   <- 0xFFF0408F (sub_FFF04002) [Code_Near_Jump]
;   <- 0xFFF041CA (sub_FFF04093) [Code_Near_Call]
;   <- 0xFFF04236 (sub_FFF041D6) [Code_Near_Jump]
;   <- 0xFFF042A9 (sub_FFF0423A) [Code_Near_Call]
;   <- 0xFFF042B1 (sub_FFF042AF) [Code_Near_Jump]
;   <- 0xFFF0434D (sub_FFF042B4) [Code_Near_Call]
;   <- 0xFFF044F8 (sub_FFF0439E) [Code_Near_Call]
;   <- 0xFFF04500 (sub_FFF044FE) [Code_Near_Jump]
;   <- 0xFFF04631 (sub_FFF04503) [Code_Near_Call]
;   <- 0xFFF04681 (sub_FFF04637) [Code_Near_Call]
;   <- 0xFFF04748 (sub_FFF046B2) [Code_Near_Call]
;   <- 0xFFF0477D (sub_FFF0474E) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF356FF (sub_FFF356FF) [Code_Near_Call]
;   -> 0xFFF04A69 (sub_FFF04A69) [Code_Near_Call]
;   -> 0xFFF039A5 (sub_FFF039A5) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Jump]
;   -> 0xFFF039D9 (sub_FFF039D9) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF047FC..0xFFF04812 ---
sub_FFF047FC:
  ; XREF IN: 0xFFF03CE1(Code_Near_Jump), 0xFFF03D12(Code_Near_Jump), 0xFFF03DE7(Code_Near_Call), 0xFFF03E0C(Code_Near_Jump), 0xFFF03E2A(Code_Near_Jump), 0xFFF03E2F(Code_Near_Jump), 0xFFF03EB6(Code_Near_Call), 0xFFF03F0B(Code_Near_Jump), ... (+15)
  FFF047FC  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF04802  8349              mov.b   r1, 0Dh[r4]
  FFF04804  5B11              movu.b  r1, r1
  FFF04806  3C4600            mov.b   #0, 6[r4]
  FFF04809  6111              cmp     #1, r1
  FFF0480B  14                beq.s   loc_FFF0480F  ; XREF OUT: 0xFFF0480F:loc_FFF0480F
  FFF0480C  3882F1            bra.w   loc_FFF0398E  ; XREF OUT: 0xFFF0398E:loc_FFF0398E
loc_FFF0480F:
  ; XREF IN: 0xFFF0480B(Code_Near_Jump)
  FFF0480F  386AF1            bra.w   loc_FFF03979  ; XREF OUT: 0xFFF03979:loc_FFF03979
; --- Chunk 0xFFF03979..0xFFF03998 ---
loc_FFF03979:
  ; XREF IN: 0xFFF0480F(Code_Near_Jump)
  FFF03979  05861D03          bsr.a   sub_FFF356FF  ; XREF OUT: 0xFFF356FF:sub_FFF356FF
  FFF0397D  6601              mov.l   #0, r1
  FFF0397F  39EA10            bsr.w   sub_FFF04A69  ; XREF OUT: 0xFFF04A69:sub_FFF04A69
  FFF03982  6611              mov.l   #1, r1
  FFF03984  392100            bsr.w   sub_FFF039A5  ; XREF OUT: 0xFFF039A5:sub_FFF039A5
  FFF03987  754111            mov.l   #11h, r1
  FFF0398A  04462200          bra.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF0398E:
  ; XREF IN: 0xFFF0480C(Code_Near_Jump)
  FFF0398E  394B00            bsr.w   sub_FFF039D9  ; XREF OUT: 0xFFF039D9:sub_FFF039D9
  FFF03991  754110            mov.l   #10h, r1
  FFF03994  043C2200          bra.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
