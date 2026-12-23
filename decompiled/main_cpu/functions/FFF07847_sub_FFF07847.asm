; ============================================================================
; Function: sub_FFF07847
; Address:  0xFFF07847 - 0xFFF07938 (size=241 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0A67C (sub_FFF0A61C) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ABEE (sub_FFF1ABEE) [Code_Near_Call]
;   -> 0xFFF07324 (sub_FFF07324) [Code_Near_Call]
;   -> 0xFFF3F446 (sub_FFF3F446) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF05884 (sub_FFF05884) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3EEC4 (sub_FFF3EEC4) [Code_Near_Call]
;   -> 0xFFF3A8FA (sub_FFF3A8FA) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
; ============================================================================

sub_FFF07847:
  ; XREF IN: 0xFFF7D4F4(Data_Offset)
  FFF07847  6603              mov.l   #0, r3
  FFF07849  6612              mov.l   #1, r2
  FFF0784B  5B11              movu.b  r1, r1
  FFF0784D  2E11              bra.b   loc_FFF0785E  ; XREF OUT: 0xFFF0785E:loc_FFF0785E
loc_FFF0784F:
  ; XREF IN: 0xFFF7D544(Data_Offset)
  FFF0784F  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07855  F457              btst    #7, [r5].b
  FFF07857  FCDB22            scgeu.l r2
  FFF0785A  6613              mov.l   #1, r3
  FFF0785C  5B11              movu.b  r1, r1
loc_FFF0785E:
  ; XREF IN: 0xFFF0784D(Code_Near_Jump), 0xFFF0A67C(Code_Near_Call)
  FFF0785E  6E69              pushm   r6-r9
  FFF07860  6080              sub     #8, sp
  FFF07862  FBF2AED50000      mov.l   #byte_D5AE, r15  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF07868  EF39              mov.l   r3, r9
  FFF0786A  58F3              movu.b  [r15], r3
  FFF0786C  EF16              mov.l   r1, r6
  FFF0786E  FB12ADD50000      mov.l   #byte_D5AD, r1  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF07874  6628              mov.l   #2, r8
  FFF07876  6607              mov.l   #0, r7
  FFF07878  4413              cmp     [r1], r3
  FFF0787A  14                beq.s   loc_FFF0787E  ; XREF OUT: 0xFFF0787E:loc_FFF0787E
  FFF0787B  713701            add     #1, r3, r7
loc_FFF0787E:
  ; XREF IN: 0xFFF0787A(Code_Near_Jump)
  FFF0787E  5B22              movu.b  r2, r2
  FFF07880  6102              cmp     #0, r2
  FFF07882  200C              beq.b   loc_FFF0788E  ; XREF OUT: 0xFFF0788E:loc_FFF0788E
  FFF07884  EF01              mov.l   sp, r1
  FFF07886  6643              mov.l   #4, r3
  FFF07888  6602              mov.l   #0, r2
  FFF0788A  7F88              sstr.b
  FFF0788C  2E20              bra.b   loc_FFF078AC  ; XREF OUT: 0xFFF078AC:loc_FFF078AC
loc_FFF0788E:
  ; XREF IN: 0xFFF07882(Code_Near_Jump)
  FFF0788E  5B77              movu.b  r7, r7
  FFF07890  6107              cmp     #0, r7
  FFF07892  1A                bne.s   loc_FFF0789C  ; XREF OUT: 0xFFF0789C:loc_FFF0789C
  FFF07893  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF07899  EC42              mov.l   [r4], r2
  FFF0789B  09                bra.s   loc_FFF078A4  ; XREF OUT: 0xFFF078A4:loc_FFF078A4
loc_FFF0789C:
  ; XREF IN: 0xFFF07892(Code_Near_Jump)
  FFF0789C  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF078A2  EC52              mov.l   [r5], r2
loc_FFF078A4:
  ; XREF IN: 0xFFF0789B(Code_Near_Jump)
  FFF078A4  EF01              mov.l   sp, r1
  FFF078A6  6653              mov.l   #5, r3
  FFF078A8  05623101          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
loc_FFF078AC:
  ; XREF IN: 0xFFF0788C(Code_Near_Jump)
  FFF078AC  5B63              movu.b  r6, r3
  FFF078AE  FB22C5890000      mov.l   #byte_89C5, r2  ; XREF OUT: 0x000089C5:byte_89C5
  FFF078B4  710104            add     #18h+var_14, sp, r1
  FFF078B7  05373301          bsr.a   sub_FFF1ABEE  ; XREF OUT: 0xFFF1ABEE:sub_FFF1ABEE
  FFF078BB  EF01              mov.l   sp, r1
  FFF078BD  3967FA            bsr.w   sub_FFF07324  ; XREF OUT: 0xFFF07324:sub_FFF07324
  FFF078C0  711600            add     #0, r1, r6
  FFF078C3  2070              beq.b   loc_FFF07933  ; XREF OUT: 0xFFF07933:loc_FFF07933
  FFF078C5  5B77              movu.b  r7, r7
  FFF078C7  6107              cmp     #0, r7
  FFF078C9  19                bne.s   loc_FFF078D2  ; XREF OUT: 0xFFF078D2:loc_FFF078D2
  FFF078CA  EF61              mov.l   r6, r1
  FFF078CC  057A7B03          bsr.a   sub_FFF3F446  ; XREF OUT: 0xFFF3F446:sub_FFF3F446
  FFF078D0  EF16              mov.l   r1, r6
loc_FFF078D2:
  ; XREF IN: 0xFFF078C9(Code_Near_Jump)
  FFF078D2  6106              cmp     #0, r6
  FFF078D4  205F              beq.b   loc_FFF07933  ; XREF OUT: 0xFFF07933:loc_FFF07933
  FFF078D6  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF078DC  5A45B105          movu.b  5B1h[r4], r5
  FFF078E0  6105              cmp     #0, r5
  FFF078E2  2151              bne.b   loc_FFF07933  ; XREF OUT: 0xFFF07933:loc_FFF07933
  FFF078E4  05C6BC03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF078E8  6101              cmp     #0, r1
  FFF078EA  2149              bne.b   loc_FFF07933  ; XREF OUT: 0xFFF07933:loc_FFF07933
  FFF078EC  6107              cmp     #0, r7
  FFF078EE  2111              bne.b   loc_FFF078FF  ; XREF OUT: 0xFFF078FF:loc_FFF078FF
  FFF078F0  0594DFFF          bsr.a   sub_FFF05884  ; XREF OUT: 0xFFF05884:sub_FFF05884
  FFF078F4  6101              cmp     #0, r1
  FFF078F6  11                beq.s   loc_FFF078FF  ; XREF OUT: 0xFFF078FF:loc_FFF078FF
  FFF078F7  053D7003          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF078FB  05177103          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
loc_FFF078FF:
  ; XREF IN: 0xFFF078EE(Code_Near_Jump), 0xFFF078F6(Code_Near_Jump)
  FFF078FF  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF07905  E346              mov.l   r6, [r4]
  FFF07907  05BD7503          bsr.a   sub_FFF3EEC4  ; XREF OUT: 0xFFF3EEC4:sub_FFF3EEC4
  FFF0790B  6129              cmp     #2, r9
  FFF0790D  211C              bne.b   loc_FFF07929  ; XREF OUT: 0xFFF07929:loc_FFF07929
  FFF0790F  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF07915  F55732            btst    #7, 32h[r5].b
  FFF07918  2015              beq.b   loc_FFF0792D  ; XREF OUT: 0xFFF0792D:loc_FFF0792D
  FFF0791A  FBF2AED50000      mov.l   #byte_D5AE, r15  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF07920  58F1              movu.b  [r15], r1
  FFF07922  05D82F03          bsr.a   sub_FFF3A8FA  ; XREF OUT: 0xFFF3A8FA:sub_FFF3A8FA
  FFF07926  6101              cmp     #0, r1
  FFF07928  15                beq.s   loc_FFF0792D  ; XREF OUT: 0xFFF0792D:loc_FFF0792D
loc_FFF07929:
  ; XREF IN: 0xFFF0790D(Code_Near_Jump)
  FFF07929  05622803          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
loc_FFF0792D:
  ; XREF IN: 0xFFF07918(Code_Near_Jump), 0xFFF07928(Code_Near_Jump)
  FFF0792D  0576AA03          bsr.a   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF07931  6608              mov.l   #0, r8
loc_FFF07933:
  ; XREF IN: 0xFFF078C3(Code_Near_Jump), 0xFFF078D4(Code_Near_Jump), 0xFFF078E2(Code_Near_Jump), 0xFFF078EA(Code_Near_Jump)
  FFF07933  EF81              mov.l   r8, r1
  FFF07935  3F6906            rtsd    #18h, r6-r9
