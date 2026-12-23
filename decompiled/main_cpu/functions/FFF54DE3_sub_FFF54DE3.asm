; ============================================================================
; Function: sub_FFF54DE3
; Address:  0xFFF54DE3 - 0xFFF54DEE (size=22 bytes, chunks=2)
; Callers (5):
;   <- 0xFFF5465B (sub_FFF54641) [Code_Near_Call]
;   <- 0xFFF5476F (sub_FFF54755) [Code_Near_Call]
;   <- 0xFFF5486F (sub_FFF5484A) [Code_Near_Call]
;   <- 0xFFF549AF (sub_FFF54998) [Code_Near_Call]
;   <- 0xFFF5C7E9 (sub_FFF5C7D2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF54E45 (sub_FFF54E45) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF54DE3..0xFFF54DEE ---
sub_FFF54DE3:
  ; XREF IN: 0xFFF5465B(Code_Near_Call), 0xFFF5476F(Code_Near_Call), 0xFFF5486F(Code_Near_Call), 0xFFF549AF(Code_Near_Call), 0xFFF5C7E9(Code_Near_Call)
  FFF54DE3  5B22              movu.b  r2, r2
  FFF54DE5  6102              cmp     #0, r2
  FFF54DE7  1D                bne.s   loc_FFF54DEC  ; XREF OUT: 0xFFF54DEC:loc_FFF54DEC
  FFF54DE8  04B238FF          bra.a   loc_FFF4869A  ; XREF OUT: 0xFFF4869A:loc_FFF4869A
loc_FFF54DEC:
  ; XREF IN: 0xFFF54DE7(Code_Near_Jump)
  FFF54DEC  2E59              bra.b   sub_FFF54E45  ; XREF OUT: 0xFFF54E45:sub_FFF54E45
; --- Chunk 0xFFF4869A..0xFFF486A5 ---
loc_FFF4869A:
  ; XREF IN: 0xFFF54DE8(Code_Near_Jump)
  FFF4869A  FB22340B0000      mov.l   #byte_B34, r2  ; XREF OUT: 0x00000B34:byte_B34
  FFF486A0  6693              mov.l   #9, r3
  FFF486A2  7F8F              smovf
  FFF486A4  02                rts
