; ============================================================================
; Function: sub_FFF6F152
; Address:  0xFFF6F152 - 0xFFF6F164 (size=18 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF6ECB3 (sub_FFF6EC8C) [Code_Near_Call]
;   <- 0xFFF6ED3F (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6ED78 (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EE10 (sub_FFF6ED05) [Code_Near_Call]
; ============================================================================

sub_FFF6F152:
  ; XREF IN: 0xFFF6ECB3(Code_Near_Call), 0xFFF6ED3F(Code_Near_Call), 0xFFF6ED78(Code_Near_Call), 0xFFF6EE10(Code_Near_Call)
  FFF6F152  FB22507DF8FF      mov.l   #unk_FFF87D50, r2  ; XREF OUT: 0xFFF87D50:unk_FFF87D50
  FFF6F158  FB12A0270000      mov.l   #byte_27A0, r1  ; XREF OUT: 0x000027A0:byte_27A0
  FFF6F15E  754340            mov.l   #40h, r3 ; '@'
  FFF6F161  7F8F              smovf
  FFF6F163  02                rts
