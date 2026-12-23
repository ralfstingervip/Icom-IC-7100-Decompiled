; ============================================================================
; Function: sub_FFF54DF9
; Address:  0xFFF54DF9 - 0xFFF54E12 (size=25 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF2C7D4 (sub_FFF2C74E) [Code_Near_Call]
;   <- 0xFFF309ED (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF315ED (sub_FFF315A4) [Code_Near_Call]
;   <- 0xFFF65D8D (sub_FFF65D26) [Code_Near_Call]
;   <- 0xFFF6F38C (sub_FFF6F374) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4A428 (sub_FFF4A428) [Code_Near_Jump]
; ============================================================================

sub_FFF54DF9:
  ; XREF IN: 0xFFF2C7D4(Code_Near_Call), 0xFFF309ED(Code_Near_Call), 0xFFF315ED(Code_Near_Call), 0xFFF65D8D(Code_Near_Call), 0xFFF6F38C(Code_Near_Call)
  FFF54DF9  5B22              movu.b  r2, r2
  FFF54DFB  6102              cmp     #0, r2
  FFF54DFD  210C              bne.b   loc_FFF54E09  ; XREF OUT: 0xFFF54E09:loc_FFF54E09
  FFF54DFF  FB22340B0000      mov.l   #byte_B34, r2  ; XREF OUT: 0x00000B34:byte_B34
  FFF54E05  042356FF          bra.a   sub_FFF4A428  ; XREF OUT: 0xFFF4A428:sub_FFF4A428
loc_FFF54E09:
  ; XREF IN: 0xFFF54DFD(Code_Near_Jump)
  FFF54E09  FB427BD10000      mov.l   #byte_D17B, r4  ; XREF OUT: 0x0000D17B:byte_D17B
  FFF54E0F  E041              mov.l   [r4], [r1]
  FFF54E11  02                rts
