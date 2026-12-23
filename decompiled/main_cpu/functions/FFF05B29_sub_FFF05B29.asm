; ============================================================================
; Function: sub_FFF05B29
; Address:  0xFFF05B29 - 0xFFF05B32 (size=9 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF071E6 (sub_FFF070F8) [Code_Near_Call]
;   <- 0xFFF0722C (sub_FFF070F8) [Code_Near_Call]
;   <- 0xFFF0F754 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF10B4F (sub_FFF10B47) [Code_Near_Call]
;   <- 0xFFF10C42 (sub_FFF10C32) [Code_Near_Call]
;   <- 0xFFF10CEB (sub_FFF10CEB) [Code_Near_Call]
;   <- 0xFFF10D0F (sub_FFF10D0F) [Code_Near_Call]
;   <- 0xFFF12B63 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF12CB6 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF1EAEE (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF218DC (sub_FFF21865) [Code_Near_Call]
;   <- 0xFFF24C0E (sub_FFF24B9F) [Code_Near_Call]
;   <- 0xFFF25998 (sub_FFF25996) [Code_Near_Call]
;   <- 0xFFF369F9 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF438A2 (sub_FFF43863) [Code_Near_Call]
; ============================================================================

sub_FFF05B29:
  ; XREF IN: 0xFFF071E6(Code_Near_Call), 0xFFF0722C(Code_Near_Call), 0xFFF0F754(Code_Near_Call), 0xFFF10B4F(Code_Near_Call), 0xFFF10C42(Code_Near_Call), 0xFFF10CEB(Code_Near_Call), 0xFFF10D0F(Code_Near_Call), 0xFFF12B63(Code_Near_Call), ... (+7)
  FFF05B29  FB5284020000      mov.l   #byte_284, r5  ; XREF OUT: 0x00000284:byte_284
  FFF05B2F  5851              movu.b  [r5], r1
  FFF05B31  02                rts
