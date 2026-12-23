; ============================================================================
; Function: sub_FFF4CEA3
; Address:  0xFFF4CEA3 - 0xFFF4CF29 (size=134 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4C987 (sub_FFF4C985) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF4D5BC (sub_FFF4D5BC) [Code_Near_Call]
;   -> 0xFFF4D5CD (sub_FFF4D5CD) [Code_Near_Call]
;   -> 0xFFF4D5EF (sub_FFF4D5EF) [Code_Near_Call]
;   -> 0xFFF4D617 (sub_FFF4D617) [Code_Near_Call]
;   -> 0xFFF4D2A1 (sub_FFF4D2A1) [Code_Near_Call]
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
;   -> 0xFFF4CC86 (sub_FFF4CC86) [Code_Near_Call]
;   -> 0xFFF4D5DE (sub_FFF4D5DE) [Code_Near_Call]
;   -> 0xFFF4CCC5 (sub_FFF4CCC5) [Code_Near_Call]
;   -> 0xFFF4CD00 (sub_FFF4CD00) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF4CEA3:
  ; XREF IN: 0xFFF4C987(Code_Near_Call)
  FFF4CEA3  7EA6              push.l  r6
  FFF4CEA5  FB62D6E60000      mov.l   #byte_E6D6, r6  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4CEAB  F56702            btst    #7, 2[r6].b
  FFF4CEAE  2078              beq.b   loc_FFF4CF26  ; XREF OUT: 0xFFF4CF26:loc_FFF4CF26
  FFF4CEB0  390C07            bsr.w   sub_FFF4D5BC  ; XREF OUT: 0xFFF4D5BC:sub_FFF4D5BC
  FFF4CEB3  6101              cmp     #0, r1
  FFF4CEB5  2171              bne.b   loc_FFF4CF26  ; XREF OUT: 0xFFF4CF26:loc_FFF4CF26
  FFF4CEB7  F16F02            bclr    #7, 2[r6].b
  FFF4CEBA  391307            bsr.w   sub_FFF4D5CD  ; XREF OUT: 0xFFF4D5CD:sub_FFF4D5CD
  FFF4CEBD  6101              cmp     #0, r1
  FFF4CEBF  202A              beq.b   loc_FFF4CEE9  ; XREF OUT: 0xFFF4CEE9:loc_FFF4CEE9
  FFF4CEC1  392E07            bsr.w   sub_FFF4D5EF  ; XREF OUT: 0xFFF4D5EF:sub_FFF4D5EF
  FFF4CEC4  6626              mov.l   #2, r6
  FFF4CEC6  6101              cmp     #0, r1
  FFF4CEC8  204D              beq.b   loc_FFF4CF15  ; XREF OUT: 0xFFF4CF15:loc_FFF4CF15
  FFF4CECA  394D07            bsr.w   sub_FFF4D617  ; XREF OUT: 0xFFF4D617:sub_FFF4D617
  FFF4CECD  EF16              mov.l   r1, r6
  FFF4CECF  39D203            bsr.w   sub_FFF4D2A1  ; XREF OUT: 0xFFF4D2A1:sub_FFF4D2A1
  FFF4CED2  FB22D9E60000      mov.l   #byte_E6D9, r2  ; XREF OUT: 0x0000E6D9:byte_E6D9
  FFF4CED8  6683              mov.l   #8, r3
  FFF4CEDA  7F8F              smovf
  FFF4CEDC  EF61              mov.l   r6, r1
  FFF4CEDE  0575C000          bsr.a   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF4CEE2  EF62              mov.l   r6, r2
  FFF4CEE4  39A2FD            bsr.w   sub_FFF4CC86  ; XREF OUT: 0xFFF4CC86:sub_FFF4CC86
  FFF4CEE7  2E2C              bra.b   loc_FFF4CF13  ; XREF OUT: 0xFFF4CF13:loc_FFF4CF13
loc_FFF4CEE9:
  ; XREF IN: 0xFFF4CEBF(Code_Near_Jump)
  FFF4CEE9  39F506            bsr.w   sub_FFF4D5DE  ; XREF OUT: 0xFFF4D5DE:sub_FFF4D5DE
  FFF4CEEC  6101              cmp     #0, r1
  FFF4CEEE  2011              beq.b   loc_FFF4CEFF  ; XREF OUT: 0xFFF4CEFF:loc_FFF4CEFF
  FFF4CEF0  392707            bsr.w   sub_FFF4D617  ; XREF OUT: 0xFFF4D617:sub_FFF4D617
  FFF4CEF3  EF12              mov.l   r1, r2
  FFF4CEF5  FB12D9E60000      mov.l   #byte_E6D9, r1  ; XREF OUT: 0x0000E6D9:byte_E6D9
  FFF4CEFB  5B22              movu.b  r2, r2
  FFF4CEFD  2E0F              bra.b   loc_FFF4CF0C  ; XREF OUT: 0xFFF4CF0C:loc_FFF4CF0C
loc_FFF4CEFF:
  ; XREF IN: 0xFFF4CEEE(Code_Near_Jump)
  FFF4CEFF  FB12D9E60000      mov.l   #byte_E6D9, r1  ; XREF OUT: 0x0000E6D9:byte_E6D9
  FFF4CF05  F56602            btst    #6, 2[r6].b
  FFF4CF08  18                bne.s   loc_FFF4CF10  ; XREF OUT: 0xFFF4CF10:loc_FFF4CF10
  FFF4CF09  7542FF            mov.l   #-1, r2
loc_FFF4CF0C:
  ; XREF IN: 0xFFF4CEFD(Code_Near_Jump)
  FFF4CF0C  39B9FD            bsr.w   sub_FFF4CCC5  ; XREF OUT: 0xFFF4CCC5:sub_FFF4CCC5
  FFF4CF0F  0C                bra.s   loc_FFF4CF13  ; XREF OUT: 0xFFF4CF13:loc_FFF4CF13
loc_FFF4CF10:
  ; XREF IN: 0xFFF4CF08(Code_Near_Jump)
  FFF4CF10  39F0FD            bsr.w   sub_FFF4CD00  ; XREF OUT: 0xFFF4CD00:sub_FFF4CD00
loc_FFF4CF13:
  ; XREF IN: 0xFFF4CEE7(Code_Near_Jump), 0xFFF4CF0F(Code_Near_Jump)
  FFF4CF13  6646              mov.l   #4, r6
loc_FFF4CF15:
  ; XREF IN: 0xFFF4CEC8(Code_Near_Jump)
  FFF4CF15  391509            bsr.w   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF4CF18  EF61              mov.l   r6, r1
  FFF4CF1A  05B68CFB          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF4CF1E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4CF24  F054              bset    #4, [r5].b
loc_FFF4CF26:
  ; XREF IN: 0xFFF4CEAE(Code_Near_Jump), 0xFFF4CEB5(Code_Near_Jump)
  FFF4CF26  3F6601            rtsd    #4, r6-r6
