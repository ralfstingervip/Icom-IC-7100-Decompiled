; ============================================================================
; Function: sub_FFF43863
; Address:  0xFFF43863 - 0xFFF4394F (size=236 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D59 (sub_FFF28C7C) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF43801 (sub_FFF43801) [Code_Near_Call]
;   -> 0xFFF68CCA (sub_FFF68CCA) [Code_Near_Call]
;   -> 0xFFF19861 (sub_FFF19861) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF36E17 (sub_FFF36E17) [Code_Near_Call]
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF43730 (sub_FFF43730) [Code_Near_Jump]
;   -> 0xFFF43768 (sub_FFF43768) [Code_Near_Jump]
; ============================================================================

sub_FFF43863:
  ; XREF IN: 0xFFF28D59(Code_Near_Call)
  FFF43863  399EFF            bsr.w   sub_FFF43801  ; XREF OUT: 0xFFF43801:sub_FFF43801
  FFF43866  FB4236BF0000      mov.l   #byte_BF36, r4  ; XREF OUT: 0x0000BF36:byte_BF36
  FFF4386C  5845              movu.b  [r4], r5
  FFF4386E  6105              cmp     #0, r5
  FFF43870  3ADB00            beq.w   loc_FFF4394B  ; XREF OUT: 0xFFF4394B:loc_FFF4394B
  FFF43873  05575402          bsr.a   sub_FFF68CCA  ; XREF OUT: 0xFFF68CCA:sub_FFF68CCA
  FFF43877  6101              cmp     #0, r1
  FFF43879  3BD200            bne.w   loc_FFF4394B  ; XREF OUT: 0xFFF4394B:loc_FFF4394B
  FFF4387C  05E55FFD          bsr.a   sub_FFF19861  ; XREF OUT: 0xFFF19861:sub_FFF19861
  FFF43880  6101              cmp     #0, r1
  FFF43882  3BC900            bne.w   loc_FFF4394B  ; XREF OUT: 0xFFF4394B:loc_FFF4394B
  FFF43885  FB4236BF0000      mov.l   #byte_BF36, r4  ; XREF OUT: 0x0000BF36:byte_BF36
  FFF4388B  5845              movu.b  [r4], r5
  FFF4388D  6105              cmp     #0, r5
  FFF4388F  3ABF00            beq.w   loc_FFF4394E  ; XREF OUT: 0xFFF4394E:loc_FFF4394E
  FFF43892  054435FF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF43896  6101              cmp     #0, r1
  FFF43898  12                beq.s   loc_FFF438A2  ; XREF OUT: 0xFFF438A2:loc_FFF438A2
  FFF43899  057E35FF          bsr.a   sub_FFF36E17  ; XREF OUT: 0xFFF36E17:sub_FFF36E17
  FFF4389D  6101              cmp     #0, r1
  FFF4389F  3AAF00            beq.w   loc_FFF4394E  ; XREF OUT: 0xFFF4394E:loc_FFF4394E
loc_FFF438A2:
  ; XREF IN: 0xFFF43898(Code_Near_Jump)
  FFF438A2  058722FC          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF438A6  6101              cmp     #0, r1
  FFF438A8  3BA600            bne.w   loc_FFF4394E  ; XREF OUT: 0xFFF4394E:loc_FFF4394E
  FFF438AB  FB226BDB0000      mov.l   #byte_DB6B, r2  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF438B1  B02D              movu.b  1[r2], r5
  FFF438B3  6105              cmp     #0, r5
  FFF438B5  12                beq.s   loc_FFF438BF  ; XREF OUT: 0xFFF438BF:loc_FFF438BF
  FFF438B6  FB3200370000      mov.l   #byte_3700, r3  ; XREF OUT: 0x00003700:byte_3700
  FFF438BC  F83500            mov.w   #0, [r3]
loc_FFF438BF:
  ; XREF IN: 0xFFF438B5(Code_Near_Jump)
  FFF438BF  39EBFC            bsr.w   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF438C2  6101              cmp     #0, r1
  FFF438C4  3B8A00            bne.w   loc_FFF4394E  ; XREF OUT: 0xFFF4394E:loc_FFF4394E
  FFF438C7  FB226BDB0000      mov.l   #byte_DB6B, r2  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF438CD  B0A5              movu.b  2[r2], r5
  FFF438CF  6105              cmp     #0, r5
  FFF438D1  2128              bne.b   loc_FFF438F9  ; XREF OUT: 0xFFF438F9:loc_FFF438F9
  FFF438D3  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF438D9  F456              btst    #6, [r5].b
  FFF438DB  1C                bne.s   loc_FFF438DF  ; XREF OUT: 0xFFF438DF:loc_FFF438DF
  FFF438DC  F457              btst    #7, [r5].b
  FFF438DE  12                beq.s   loc_FFF438E8  ; XREF OUT: 0xFFF438E8:loc_FFF438E8
loc_FFF438DF:
  ; XREF IN: 0xFFF438DB(Code_Near_Jump)
  FFF438DF  FB3200370000      mov.l   #byte_3700, r3  ; XREF OUT: 0x00003700:byte_3700
  FFF438E5  F83500            mov.w   #0, [r3]
loc_FFF438E8:
  ; XREF IN: 0xFFF438DE(Code_Near_Jump)
  FFF438E8  FB3200370000      mov.l   #byte_3700, r3  ; XREF OUT: 0x00003700:byte_3700
  FFF438EE  5C35              movu.w  [r3], r5
  FFF438F0  76051405          cmp     #514h, r5
  FFF438F4  235A              bltu.b  loc_FFF4394E  ; XREF OUT: 0xFFF4394E:loc_FFF4394E
  FFF438F6  383AFE            bra.w   sub_FFF43730  ; XREF OUT: 0xFFF43730:sub_FFF43730
loc_FFF438F9:
  ; XREF IN: 0xFFF438D1(Code_Near_Jump)
  FFF438F9  B125              movu.b  4[r2], r5
  FFF438FB  6115              cmp     #1, r5
  FFF438FD  2012              beq.b   loc_FFF4390F  ; XREF OUT: 0xFFF4390F:loc_FFF4390F
  FFF438FF  6125              cmp     #2, r5
  FFF43901  201F              beq.b   loc_FFF43920  ; XREF OUT: 0xFFF43920:loc_FFF43920
  FFF43903  FB3200370000      mov.l   #byte_3700, r3  ; XREF OUT: 0x00003700:byte_3700
  FFF43909  6135              cmp     #3, r5
  FFF4390B  2024              beq.b   loc_FFF4392F  ; XREF OUT: 0xFFF4392F:loc_FFF4392F
  FFF4390D  2E2B              bra.b   loc_FFF43938  ; XREF OUT: 0xFFF43938:loc_FFF43938
loc_FFF4390F:
  ; XREF IN: 0xFFF438FD(Code_Near_Jump)
  FFF4390F  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF43915  5845              movu.b  [r4], r5
  FFF43917  6105              cmp     #0, r5
  FFF43919  2032              beq.b   loc_FFF4394B  ; XREF OUT: 0xFFF4394B:loc_FFF4394B
  FFF4391B  3C2402            mov.b   #2, 4[r2]
  FFF4391E  2E23              bra.b   loc_FFF43941  ; XREF OUT: 0xFFF43941:loc_FFF43941
loc_FFF43920:
  ; XREF IN: 0xFFF43901(Code_Near_Jump)
  FFF43920  FB3200370000      mov.l   #byte_3700, r3  ; XREF OUT: 0x00003700:byte_3700
  FFF43926  5C35              movu.w  [r3], r5
  FFF43928  75553E            cmp     #3Eh, r5 ; '>'
  FFF4392B  2220              bgeu.b  loc_FFF4394B  ; XREF OUT: 0xFFF4394B:loc_FFF4394B
  FFF4392D  2E21              bra.b   loc_FFF4394E  ; XREF OUT: 0xFFF4394E:loc_FFF4394E
loc_FFF4392F:
  ; XREF IN: 0xFFF4390B(Code_Near_Jump)
  FFF4392F  5C35              movu.w  [r3], r5
  FFF43931  75557D            cmp     #7Dh, r5 ; '}'
  FFF43934  2217              bgeu.b  loc_FFF4394B  ; XREF OUT: 0xFFF4394B:loc_FFF4394B
  FFF43936  2E18              bra.b   loc_FFF4394E  ; XREF OUT: 0xFFF4394E:loc_FFF4394E
loc_FFF43938:
  ; XREF IN: 0xFFF4390D(Code_Near_Jump)
  FFF43938  5C35              movu.w  [r3], r5
  FFF4393A  61C5              cmp     #0Ch, r5
  FFF4393C  2312              bltu.b  loc_FFF4394E  ; XREF OUT: 0xFFF4394E:loc_FFF4394E
  FFF4393E  3C2401            mov.b   #1, 4[r2]
loc_FFF43941:
  ; XREF IN: 0xFFF4391E(Code_Near_Jump)
  FFF43941  FB3200370000      mov.l   #byte_3700, r3  ; XREF OUT: 0x00003700:byte_3700
  FFF43947  F83500            mov.w   #0, [r3]
  FFF4394A  02                rts
loc_FFF4394B:
  ; XREF IN: 0xFFF43870(Code_Near_Jump), 0xFFF43879(Code_Near_Jump), 0xFFF43882(Code_Near_Jump), 0xFFF43919(Code_Near_Jump), 0xFFF4392B(Code_Near_Jump), 0xFFF43934(Code_Near_Jump)
  FFF4394B  381DFE            bra.w   sub_FFF43768  ; XREF OUT: 0xFFF43768:sub_FFF43768
loc_FFF4394E:
  ; XREF IN: 0xFFF4388F(Code_Near_Jump), 0xFFF4389F(Code_Near_Jump), 0xFFF438A8(Code_Near_Jump), 0xFFF438C4(Code_Near_Jump), 0xFFF438F4(Code_Near_Jump), 0xFFF4392D(Code_Near_Jump), 0xFFF43936(Code_Near_Jump), 0xFFF4393C(Code_Near_Jump)
  FFF4394E  02                rts
