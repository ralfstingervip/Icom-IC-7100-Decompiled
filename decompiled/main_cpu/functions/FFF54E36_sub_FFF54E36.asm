; ============================================================================
; Function: sub_FFF54E36
; Address:  0xFFF54E36 - 0xFFF54E45 (size=15 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF2C726 (sub_FFF2C70E) [Code_Near_Call]
;   <- 0xFFF2C754 (sub_FFF2C74E) [Code_Near_Call]
;   <- 0xFFF3099B (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF315CC (sub_FFF315A4) [Code_Near_Call]
;   <- 0xFFF34684 (sub_FFF3467C) [Code_Near_Call]
;   <- 0xFFF3B81B (sub_FFF3B80F) [Code_Near_Call]
;   <- 0xFFF3C975 (sub_FFF3C971) [Code_Near_Call]
;   <- 0xFFF4617F (sub_FFF46159) [Code_Near_Call]
;   <- 0xFFF46DA3 (sub_FFF46DA1) [Code_Near_Call]
;   <- 0xFFF472C7 (sub_FFF47168) [Code_Near_Call]
;   <- 0xFFF473F4 (sub_FFF473DE) [Code_Near_Call]
;   <- 0xFFF4A2EC (sub_FFF4A2C6) [Code_Near_Call]
;   <- 0xFFF4DEC2 (sub_FFF4DEC0) [Code_Near_Call]
;   <- 0xFFF544D6 (sub_FFF544D3) [Code_Near_Call]
;   <- 0xFFF5452F (sub_FFF54525) [Code_Near_Call]
;   <- 0xFFF545F1 (sub_FFF545C5) [Code_Near_Call]
;   <- 0xFFF54A94 (sub_FFF549D4) [Code_Near_Call]
;   <- 0xFFF54BE4 (sub_FFF54BD1) [Code_Near_Call]
;   <- 0xFFF5C7D7 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF65D82 (sub_FFF65D26) [Code_Near_Call]
;   <- 0xFFF6F37E (sub_FFF6F374) [Code_Near_Call]
; ============================================================================

sub_FFF54E36:
  ; XREF IN: 0xFFF2C726(Code_Near_Call), 0xFFF2C754(Code_Near_Call), 0xFFF3099B(Code_Near_Call), 0xFFF315CC(Code_Near_Call), 0xFFF34684(Code_Near_Call), 0xFFF3B81B(Code_Near_Call), 0xFFF3C975(Code_Near_Call), 0xFFF4617F(Code_Near_Call), ... (+13)
  FFF54E36  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF54E3C  594597            movu.b  97h[r4], r5
  FFF54E3F  6125              cmp     #2, r5
  FFF54E41  FCDB10            sceq.l  r1
  FFF54E44  02                rts
