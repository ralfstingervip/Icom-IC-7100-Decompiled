; ============================================================================
; Function: sub_FFF54DC9
; Address:  0xFFF54DC9 - 0xFFF54DE3 (size=26 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF1142B (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF2C75F (sub_FFF2C74E) [Code_Near_Call]
;   <- 0xFFF2CE77 (sub_FFF2CE54) [Code_Near_Call]
;   <- 0xFFF309A1 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30BE2 (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF31123 (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF312F0 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF3B823 (sub_FFF3B80F) [Code_Near_Call]
;   <- 0xFFF54BE9 (sub_FFF54BD1) [Code_Near_Call]
;   <- 0xFFF65D7A (sub_FFF65D26) [Code_Near_Call]
;   <- 0xFFF6F376 (sub_FFF6F374) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF48918 (sub_FFF48918) [Code_Near_Jump]
; ============================================================================

sub_FFF54DC9:
  ; XREF IN: 0xFFF1142B(Code_Near_Call), 0xFFF2C75F(Code_Near_Call), 0xFFF2CE77(Code_Near_Call), 0xFFF309A1(Code_Near_Call), 0xFFF30BE2(Code_Near_Call), 0xFFF31123(Code_Near_Call), 0xFFF312F0(Code_Near_Call), 0xFFF3B823(Code_Near_Call), ... (+3)
  FFF54DC9  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF54DCF  594597            movu.b  97h[r4], r5
  FFF54DD2  6105              cmp     #0, r5
  FFF54DD4  200C              beq.b   loc_FFF54DE0  ; XREF OUT: 0xFFF54DE0:loc_FFF54DE0
  FFF54DD6  6125              cmp     #2, r5
  FFF54DD8  1C                bne.s   loc_FFF54DDC  ; XREF OUT: 0xFFF54DDC:loc_FFF54DDC
  FFF54DD9  6611              mov.l   #1, r1
  FFF54DDB  02                rts
loc_FFF54DDC:
  ; XREF IN: 0xFFF54DD8(Code_Near_Jump)
  FFF54DDC  043C3BFF          bra.a   sub_FFF48918  ; XREF OUT: 0xFFF48918:sub_FFF48918
loc_FFF54DE0:
  ; XREF IN: 0xFFF54DD4(Code_Near_Jump)
  FFF54DE0  6601              mov.l   #0, r1
  FFF54DE2  02                rts
