; ============================================================================
; Function: sub_FFF54DEE
; Address:  0xFFF54DEE - 0xFFF54DF9 (size=22 bytes, chunks=2)
; Callers (5):
;   <- 0xFFF54663 (sub_FFF54641) [Code_Near_Call]
;   <- 0xFFF54777 (sub_FFF54755) [Code_Near_Call]
;   <- 0xFFF54877 (sub_FFF5484A) [Code_Near_Call]
;   <- 0xFFF549B7 (sub_FFF54998) [Code_Near_Call]
;   <- 0xFFF5C7F2 (sub_FFF5C7D2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF54E4F (sub_FFF54E4F) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF54DEE..0xFFF54DF9 ---
sub_FFF54DEE:
  ; XREF IN: 0xFFF54663(Code_Near_Call), 0xFFF54777(Code_Near_Call), 0xFFF54877(Code_Near_Call), 0xFFF549B7(Code_Near_Call), 0xFFF5C7F2(Code_Near_Call)
  FFF54DEE  5B22              movu.b  r2, r2
  FFF54DF0  6102              cmp     #0, r2
  FFF54DF2  1D                bne.s   loc_FFF54DF7  ; XREF OUT: 0xFFF54DF7:loc_FFF54DF7
  FFF54DF3  04B238FF          bra.a   loc_FFF486A5  ; XREF OUT: 0xFFF486A5:loc_FFF486A5
loc_FFF54DF7:
  ; XREF IN: 0xFFF54DF2(Code_Near_Jump)
  FFF54DF7  2E58              bra.b   sub_FFF54E4F  ; XREF OUT: 0xFFF54E4F:sub_FFF54E4F
; --- Chunk 0xFFF486A5..0xFFF486B0 ---
loc_FFF486A5:
  ; XREF IN: 0xFFF54DF3(Code_Near_Jump)
  FFF486A5  FB223D0B0000      mov.l   #byte_B3D, r2  ; XREF OUT: 0x00000B3D:byte_B3D
  FFF486AB  66A3              mov.l   #0Ah, r3
  FFF486AD  7F8F              smovf
  FFF486AF  02                rts
