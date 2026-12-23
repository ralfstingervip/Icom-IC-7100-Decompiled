; ============================================================================
; Function: sub_FFF2C8C0
; Address:  0xFFF2C8C0 - 0xFFF2C8DA (size=26 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF09249 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF092DB (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF2BEB3 (sub_FFF2BEA3) [Code_Near_Call]
;   <- 0xFFF2C8DA (sub_FFF2C8DA) [Code_Near_Call]
;   <- 0xFFF2C93F (sub_FFF2C93B) [Code_Near_Call]
; ============================================================================

sub_FFF2C8C0:
  ; XREF IN: 0xFFF09249(Code_Near_Call), 0xFFF092DB(Code_Near_Call), 0xFFF2BEB3(Code_Near_Call), 0xFFF2C8DA(Code_Near_Call), 0xFFF2C93F(Code_Near_Call)
  FFF2C8C0  6601              mov.l   #0, r1
  FFF2C8C2  6663              mov.l   #6, r3
  FFF2C8C4  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
loc_FFF2C8CA:
  ; XREF IN: 0xFFF2C8D5(Code_Near_Jump)
  FFF2C8CA  5845              movu.b  [r4], r5
  FFF2C8CC  6105              cmp     #0, r5
  FFF2C8CE  13                beq.s   loc_FFF2C8D1  ; XREF OUT: 0xFFF2C8D1:loc_FFF2C8D1
  FFF2C8CF  6211              add     #1, r1
loc_FFF2C8D1:
  ; XREF IN: 0xFFF2C8CE(Code_Near_Jump)
  FFF2C8D1  6214              add     #1, r4
  FFF2C8D3  6013              sub     #1, r3
  FFF2C8D5  21F5              bne.b   loc_FFF2C8CA  ; XREF OUT: 0xFFF2C8CA:loc_FFF2C8CA
  FFF2C8D7  5B11              movu.b  r1, r1
  FFF2C8D9  02                rts
