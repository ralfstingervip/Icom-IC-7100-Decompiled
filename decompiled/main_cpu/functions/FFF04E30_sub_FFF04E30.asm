; ============================================================================
; Function: sub_FFF04E30
; Address:  0xFFF04E30 - 0xFFF04E33 (size=3 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF04D08 (sub_FFF04CD1) [Code_Near_Call]
;   <- 0xFFF04DCD (sub_FFF04D5B) [Code_Near_Call]
;   <- 0xFFF425FA (sub_FFF425F8) [Code_Near_Call]
;   <- 0xFFF42890 (sub_FFF42830) [Code_Near_Call]
;   <- 0xFFF42A0F (sub_FFF42A00) [Code_Near_Call]
;   <- 0xFFF42A40 (sub_FFF42A39) [Code_Near_Call]
; ============================================================================

sub_FFF04E30:
  ; XREF IN: 0xFFF04D08(Code_Near_Call), 0xFFF04DCD(Code_Near_Call), 0xFFF425FA(Code_Near_Call), 0xFFF42890(Code_Near_Call), 0xFFF42A0F(Code_Near_Call), 0xFFF42A40(Code_Near_Call)
  FFF04E30  6601              mov.l   #0, r1
  FFF04E32  02                rts
