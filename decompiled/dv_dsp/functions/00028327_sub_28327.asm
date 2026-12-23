; ============================================================================
; Function: sub_28327
; Address:  0x00028327 - 0x00028338 (size=17 bytes, chunks=1)
; Callers (6):
;   <- 0x00021B18 (sub_21A7C) [Code_Near_Call]
;   <- 0x00021B29 (sub_21A7C) [Code_Near_Call]
;   <- 0x00021B86 (sub_21B63) [Code_Near_Call]
;   <- 0x0002584D (sub_25824) [Code_Near_Call]
;   <- 0x00025886 (sub_25824) [Code_Near_Call]
;   <- 0x0002984F (sub_29717) [Code_Near_Call]
; ============================================================================

sub_28327:
  ; XREF IN: 0x00021B18(Code_Near_Call), 0x00021B29(Code_Near_Call), 0x00021B86(Code_Near_Call), 0x0002584D(Code_Near_Call), 0x00025886(Code_Near_Call), 0x0002984F(Code_Near_Call)
  00028327  3C00              mov     #0, AC0
  00028329  65B4              bcc     locret_28336, T0 <= #0  ; XREF OUT: 0x00028336:locret_28336
  0002832B  7C000194          sub     #1, T0, AR1
  0002832F  529C              mov     AR1, CSR
  00028331  4800              rpt     CSR
  00028333  D60300            add     *AR0+, AC0
locret_28336:
  ; XREF IN: 0x00028329(Code_Near_Jump)
  00028336  4804              ret
