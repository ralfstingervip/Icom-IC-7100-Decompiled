; ============================================================================
; Function: sub_FFF17B85
; Address:  0xFFF17B85 - 0xFFF17B95 (size=16 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF08B73 (sub_FFF08AFC) [Code_Near_Call]
;   <- 0xFFF08B81 (sub_FFF08AFC) [Code_Near_Call]
;   <- 0xFFF0B225 (sub_FFF0B216) [Code_Near_Call]
;   <- 0xFFF17B1C (sub_FFF17B1A) [Code_Near_Call]
;   <- 0xFFF17C5F (sub_FFF17C50) [Code_Near_Call]
;   <- 0xFFF2D0D4 (sub_FFF2D0AE) [Code_Near_Call]
;   <- 0xFFF2D248 (sub_FFF2D217) [Code_Near_Call]
;   <- 0xFFF2D277 (sub_FFF2D26F) [Code_Near_Call]
; ============================================================================

sub_FFF17B85:
  ; XREF IN: 0xFFF08B73(Code_Near_Call), 0xFFF08B81(Code_Near_Call), 0xFFF0B225(Code_Near_Call), 0xFFF17B1C(Code_Near_Call), 0xFFF17C5F(Code_Near_Call), 0xFFF2D0D4(Code_Near_Call), 0xFFF2D248(Code_Near_Call), 0xFFF2D277(Code_Near_Call)
  FFF17B85  5B15              movu.b  r1, r5
  FFF17B87  6015              sub     #1, r5
  FFF17B89  FB121BBE0000      mov.l   #byte_BE1B, r1  ; XREF OUT: 0x0000BE1B:byte_BE1B
  FFF17B8F  751546            mul     #46h, r5 ; 'F'
  FFF17B92  4B51              add     r5, r1
  FFF17B94  02                rts
