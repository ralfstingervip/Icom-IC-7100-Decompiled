; ============================================================================
; Function: sub_FFF54E12
; Address:  0xFFF54E12 - 0xFFF54E2B (size=25 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF2C7DD (sub_FFF2C74E) [Code_Near_Call]
;   <- 0xFFF309F6 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF315F6 (sub_FFF315A4) [Code_Near_Call]
;   <- 0xFFF65D96 (sub_FFF65D26) [Code_Near_Call]
;   <- 0xFFF6F398 (sub_FFF6F374) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4A49F (sub_FFF4A49F) [Code_Near_Jump]
; ============================================================================

sub_FFF54E12:
  ; XREF IN: 0xFFF2C7DD(Code_Near_Call), 0xFFF309F6(Code_Near_Call), 0xFFF315F6(Code_Near_Call), 0xFFF65D96(Code_Near_Call), 0xFFF6F398(Code_Near_Call)
  FFF54E12  5B22              movu.b  r2, r2
  FFF54E14  6102              cmp     #0, r2
  FFF54E16  210C              bne.b   loc_FFF54E22  ; XREF OUT: 0xFFF54E22:loc_FFF54E22
  FFF54E18  FB223D0B0000      mov.l   #byte_B3D, r2  ; XREF OUT: 0x00000B3D:byte_B3D
  FFF54E1E  048156FF          bra.a   sub_FFF4A49F  ; XREF OUT: 0xFFF4A49F:sub_FFF4A49F
loc_FFF54E22:
  ; XREF IN: 0xFFF54E16(Code_Near_Jump)
  FFF54E22  FB427FD10000      mov.l   #byte_D17F, r4  ; XREF OUT: 0x0000D17F:byte_D17F
  FFF54E28  E041              mov.l   [r4], [r1]
  FFF54E2A  02                rts
