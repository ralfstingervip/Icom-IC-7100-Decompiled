; ============================================================================
; Function: sub_FFF2C70E
; Address:  0xFFF2C70E - 0xFFF2C73D (size=47 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF090D9 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF2C743 (sub_FFF2C73D) [Code_Near_Call]
;   <- 0xFFF2C7E5 (sub_FFF2C74E) [Code_Near_Call]
;   <- 0xFFF5451F (sub_FFF5450E) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Call]
;   -> 0xFFF4A2BD (sub_FFF4A2BD) [Code_Near_Call]
;   -> 0xFFF4AC54 (sub_FFF4AC54) [Code_Near_Call]
; ============================================================================

sub_FFF2C70E:
  ; XREF IN: 0xFFF090D9(Code_Near_Call), 0xFFF2C743(Code_Near_Call), 0xFFF2C7E5(Code_Near_Call), 0xFFF5451F(Code_Near_Call)
  FFF2C70E  7EA6              push.l  r6
  FFF2C710  EF16              mov.l   r1, r6
  FFF2C712  05E59500          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF2C716  EF62              mov.l   r6, r2
  FFF2C718  FB127BD10000      mov.l   #byte_D17B, r1  ; XREF OUT: 0x0000D17B:byte_D17B
  FFF2C71E  66C3              mov.l   #0Ch, r3
  FFF2C720  7F8F              smovf
  FFF2C722  05F29500          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF2C726  05108702          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF2C72A  6101              cmp     #0, r1
  FFF2C72C  200E              beq.b   loc_FFF2C73A  ; XREF OUT: 0xFFF2C73A:loc_FFF2C73A
  FFF2C72E  05ED8502          bsr.a   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B
  FFF2C732  058BDB01          bsr.a   sub_FFF4A2BD  ; XREF OUT: 0xFFF4A2BD:sub_FFF4A2BD
  FFF2C736  051EE501          bsr.a   sub_FFF4AC54  ; XREF OUT: 0xFFF4AC54:sub_FFF4AC54
loc_FFF2C73A:
  ; XREF IN: 0xFFF2C72C(Code_Near_Jump)
  FFF2C73A  3F6601            rtsd    #4, r6-r6
