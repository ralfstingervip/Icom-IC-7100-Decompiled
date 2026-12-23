; ============================================================================
; Function: sub_FFF4E93D
; Address:  0xFFF4E93D - 0xFFF4EAF2 (size=437 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECC2 (sub_FFF4EBC0) [Code_Near_Call]
; Callees (21):
;   -> 0xFFF4DCB9 (sub_FFF4DCB9) [Code_Near_Call]
;   -> 0xFFF4DD55 (sub_FFF4DD55) [Code_Near_Call]
;   -> 0xFFF5354F (sub_FFF5354F) [Code_Near_Call]
;   -> 0xFFF11A7B (sub_FFF11A7B) [Code_Near_Call]
;   -> 0xFFF4F2E6 (sub_FFF4F2E6) [Code_Near_Call]
;   -> 0xFFF4F2D1 (sub_FFF4F2D1) [Code_Near_Call]
;   -> 0xFFF4714D (sub_FFF4714D) [Code_Near_Call]
;   -> 0xFFF44E47 (sub_FFF44E47) [Code_Near_Call]
;   -> 0xFFF4DD08 (sub_FFF4DD08) [Code_Near_Call]
;   -> 0xFFF4DE97 (sub_FFF4DE97) [Code_Near_Call]
;   -> 0xFFF4DEA1 (sub_FFF4DEA1) [Code_Near_Call]
;   -> 0xFFF4463C (sub_FFF4463C) [Code_Near_Call]
;   -> 0xFFF6871C (sub_FFF6871C) [Code_Near_Call]
;   -> 0xFFF44E36 (sub_FFF44E36) [Code_Near_Call]
;   -> 0xFFF4E912 (sub_FFF4E912) [Code_Near_Call]
;   -> 0xFFF4A252 (sub_FFF4A252) [Code_Near_Call]
;   -> 0xFFF4DCA1 (sub_FFF4DCA1) [Code_Near_Call]
;   -> 0xFFF445C9 (sub_FFF445C9) [Code_Near_Call]
;   -> 0xFFF4459C (sub_FFF4459C) [Code_Near_Call]
;   -> 0xFFF4E8EF (sub_FFF4E8EF) [Code_Near_Call]
;   -> 0xFFF464C3 (sub_FFF464C3) [Code_Near_Call]
; ============================================================================

sub_FFF4E93D:
  ; XREF IN: 0xFFF4ECC2(Code_Near_Call)
  FFF4E93D  7EA6              push.l  r6
  FFF4E93F  057AF3FF          bsr.a   sub_FFF4DCB9  ; XREF OUT: 0xFFF4DCB9:sub_FFF4DCB9
  FFF4E943  6606              mov.l   #0, r6
  FFF4E945  6101              cmp     #0, r1
  FFF4E947  2054              beq.b   loc_FFF4E99B  ; XREF OUT: 0xFFF4E99B:loc_FFF4E99B
  FFF4E949  050CF4FF          bsr.a   sub_FFF4DD55  ; XREF OUT: 0xFFF4DD55:sub_FFF4DD55
  FFF4E94D  6101              cmp     #0, r1
  FFF4E94F  204C              beq.b   loc_FFF4E99B  ; XREF OUT: 0xFFF4E99B:loc_FFF4E99B
  FFF4E951  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF4E957  F454              btst    #4, [r5].b
  FFF4E959  2042              beq.b   loc_FFF4E99B  ; XREF OUT: 0xFFF4E99B:loc_FFF4E99B
  FFF4E95B  FB4204E70000      mov.l   #byte_E704, r4  ; XREF OUT: 0x0000E704:byte_E704
  FFF4E961  5845              movu.b  [r4], r5
  FFF4E963  6105              cmp     #0, r5
  FFF4E965  213F              bne.b   loc_FFF4E9A4  ; XREF OUT: 0xFFF4E9A4:loc_FFF4E9A4
  FFF4E967  F84401            mov.b   #1, [r4]
  FFF4E96A  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF4E970  B3CD              movu.b  0Fh[r4], r5
  FFF4E972  64F5              and     #0Fh, r5
  FFF4E974  6185              cmp     #8, r5
  FFF4E976  1D                bne.s   loc_FFF4E97B  ; XREF OUT: 0xFFF4E97B:loc_FFF4E97B
  FFF4E977  05D84B00          bsr.a   sub_FFF5354F  ; XREF OUT: 0xFFF5354F:sub_FFF5354F
loc_FFF4E97B:
  ; XREF IN: 0xFFF4E976(Code_Near_Jump)
  FFF4E97B  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4E981  59457C            movu.b  7Ch[r4], r5
  FFF4E984  6105              cmp     #0, r5
  FFF4E986  201E              beq.b   loc_FFF4E9A4  ; XREF OUT: 0xFFF4E9A4:loc_FFF4E9A4
  FFF4E988  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF4E98E  F456              btst    #6, [r5].b
  FFF4E990  2114              bne.b   loc_FFF4E9A4  ; XREF OUT: 0xFFF4E9A4:loc_FFF4E9A4
  FFF4E992  6602              mov.l   #0, r2
  FFF4E994  6621              mov.l   #2, r1
  FFF4E996  05E530FC          bsr.a   sub_FFF11A7B  ; XREF OUT: 0xFFF11A7B:sub_FFF11A7B
  FFF4E99A  0A                bra.s   loc_FFF4E9A4  ; XREF OUT: 0xFFF4E9A4:loc_FFF4E9A4
loc_FFF4E99B:
  ; XREF IN: 0xFFF4E947(Code_Near_Jump), 0xFFF4E94F(Code_Near_Jump), 0xFFF4E959(Code_Near_Jump)
  FFF4E99B  FB4204E70000      mov.l   #byte_E704, r4  ; XREF OUT: 0x0000E704:byte_E704
  FFF4E9A1  F84400            mov.b   #0, [r4]
loc_FFF4E9A4:
  ; XREF IN: 0xFFF4E965(Code_Near_Jump), 0xFFF4E986(Code_Near_Jump), 0xFFF4E990(Code_Near_Jump), 0xFFF4E99A(Code_Near_Jump)
  FFF4E9A4  0515F3FF          bsr.a   sub_FFF4DCB9  ; XREF OUT: 0xFFF4DCB9:sub_FFF4DCB9
  FFF4E9A8  FB2206E70000      mov.l   #byte_E706, r2  ; XREF OUT: 0x0000E706:byte_E706
  FFF4E9AE  6101              cmp     #0, r1
  FFF4E9B0  2056              beq.b   loc_FFF4EA06  ; XREF OUT: 0xFFF4EA06:loc_FFF4EA06
  FFF4E9B2  5825              movu.b  [r2], r5
  FFF4E9B4  6105              cmp     #0, r5
  FFF4E9B6  2114              bne.b   loc_FFF4E9CA  ; XREF OUT: 0xFFF4E9CA:loc_FFF4E9CA
  FFF4E9B8  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF4E9BE  F452              btst    #2, [r5].b
  FFF4E9C0  12                beq.s   loc_FFF4E9CA  ; XREF OUT: 0xFFF4E9CA:loc_FFF4E9CA
  FFF4E9C1  FB3212DA0000      mov.l   #byte_DA12, r3  ; XREF OUT: 0x0000DA12:byte_DA12
  FFF4E9C7  F8340A            mov.b   #0Ah, [r3]
loc_FFF4E9CA:
  ; XREF IN: 0xFFF4E9B6(Code_Near_Jump), 0xFFF4E9C0(Code_Near_Jump)
  FFF4E9CA  058BF3FF          bsr.a   sub_FFF4DD55  ; XREF OUT: 0xFFF4DD55:sub_FFF4DD55
  FFF4E9CE  6101              cmp     #0, r1
  FFF4E9D0  201E              beq.b   loc_FFF4E9EE  ; XREF OUT: 0xFFF4E9EE:loc_FFF4E9EE
  FFF4E9D2  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF4E9D8  F452              btst    #2, [r5].b
  FFF4E9DA  2014              beq.b   loc_FFF4E9EE  ; XREF OUT: 0xFFF4E9EE:loc_FFF4E9EE
  FFF4E9DC  FB3212DA0000      mov.l   #byte_DA12, r3  ; XREF OUT: 0x0000DA12:byte_DA12
  FFF4E9E2  5835              movu.b  [r3], r5
  FFF4E9E4  6105              cmp     #0, r5
  FFF4E9E6  18                bne.s   loc_FFF4E9EE  ; XREF OUT: 0xFFF4E9EE:loc_FFF4E9EE
  FFF4E9E7  6616              mov.l   #1, r6
  FFF4E9E9  05FD0800          bsr.a   sub_FFF4F2E6  ; XREF OUT: 0xFFF4F2E6:sub_FFF4F2E6
  FFF4E9ED  0D                bra.s   loc_FFF4E9F2  ; XREF OUT: 0xFFF4E9F2:loc_FFF4E9F2
loc_FFF4E9EE:
  ; XREF IN: 0xFFF4E9D0(Code_Near_Jump), 0xFFF4E9DA(Code_Near_Jump), 0xFFF4E9E6(Code_Near_Jump)
  FFF4E9EE  05E30800          bsr.a   sub_FFF4F2D1  ; XREF OUT: 0xFFF4F2D1:sub_FFF4F2D1
loc_FFF4E9F2:
  ; XREF IN: 0xFFF4E9ED(Code_Near_Jump)
  FFF4E9F2  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF4E9F8  F452              btst    #2, [r5].b
  FFF4E9FA  FCDB52            scgeu.l r5
  FFF4E9FD  FB2206E70000      mov.l   #byte_E706, r2  ; XREF OUT: 0x0000E706:byte_E706
  FFF4EA03  C325              mov.b   r5, [r2]
  FFF4EA05  0C                bra.s   loc_FFF4EA09  ; XREF OUT: 0xFFF4EA09:loc_FFF4EA09
loc_FFF4EA06:
  ; XREF IN: 0xFFF4E9B0(Code_Near_Jump)
  FFF4EA06  F82400            mov.b   #0, [r2]
loc_FFF4EA09:
  ; XREF IN: 0xFFF4EA05(Code_Near_Jump)
  FFF4EA09  EF61              mov.l   r6, r1
  FFF4EA0B  054287FF          bsr.a   sub_FFF4714D  ; XREF OUT: 0xFFF4714D:sub_FFF4714D
  FFF4EA0F  EF61              mov.l   r6, r1
  FFF4EA11  053664FF          bsr.a   sub_FFF44E47  ; XREF OUT: 0xFFF44E47:sub_FFF44E47
  FFF4EA15  05A4F2FF          bsr.a   sub_FFF4DCB9  ; XREF OUT: 0xFFF4DCB9:sub_FFF4DCB9
  FFF4EA19  6101              cmp     #0, r1
  FFF4EA1B  2041              beq.b   loc_FFF4EA5C  ; XREF OUT: 0xFFF4EA5C:loc_FFF4EA5C
  FFF4EA1D  05EBF2FF          bsr.a   sub_FFF4DD08  ; XREF OUT: 0xFFF4DD08:sub_FFF4DD08
  FFF4EA21  6101              cmp     #0, r1
  FFF4EA23  2039              beq.b   loc_FFF4EA5C  ; XREF OUT: 0xFFF4EA5C:loc_FFF4EA5C
  FFF4EA25  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF4EA2B  F454              btst    #4, [r5].b
  FFF4EA2D  202F              beq.b   loc_FFF4EA5C  ; XREF OUT: 0xFFF4EA5C:loc_FFF4EA5C
  FFF4EA2F  0568F4FF          bsr.a   sub_FFF4DE97  ; XREF OUT: 0xFFF4DE97:sub_FFF4DE97
  FFF4EA33  6101              cmp     #0, r1
  FFF4EA35  2010              beq.b   loc_FFF4EA45  ; XREF OUT: 0xFFF4EA45:loc_FFF4EA45
  FFF4EA37  6601              mov.l   #0, r1
  FFF4EA39  0568F4FF          bsr.a   sub_FFF4DEA1  ; XREF OUT: 0xFFF4DEA1:sub_FFF4DEA1
  FFF4EA3D  05FF5BFF          bsr.a   sub_FFF4463C  ; XREF OUT: 0xFFF4463C:sub_FFF4463C
  FFF4EA41  05DB9C01          bsr.a   sub_FFF6871C  ; XREF OUT: 0xFFF6871C:sub_FFF6871C
loc_FFF4EA45:
  ; XREF IN: 0xFFF4EA35(Code_Near_Jump)
  FFF4EA45  FB5201E70000      mov.l   #byte_E701, r5  ; XREF OUT: 0x0000E701:byte_E701
  FFF4EA4B  F457              btst    #7, [r5].b
  FFF4EA4D  2117              bne.b   loc_FFF4EA64  ; XREF OUT: 0xFFF4EA64:loc_FFF4EA64
  FFF4EA4F  05E763FF          bsr.a   sub_FFF44E36  ; XREF OUT: 0xFFF44E36:sub_FFF44E36
  FFF4EA53  FB5201E70000      mov.l   #byte_E701, r5  ; XREF OUT: 0x0000E701:byte_E701
  FFF4EA59  F057              bset    #7, [r5].b
  FFF4EA5B  09                bra.s   loc_FFF4EA64  ; XREF OUT: 0xFFF4EA64:loc_FFF4EA64
loc_FFF4EA5C:
  ; XREF IN: 0xFFF4EA1B(Code_Near_Jump), 0xFFF4EA23(Code_Near_Jump), 0xFFF4EA2D(Code_Near_Jump)
  FFF4EA5C  FB5201E70000      mov.l   #byte_E701, r5  ; XREF OUT: 0x0000E701:byte_E701
  FFF4EA62  F05F              bclr    #7, [r5].b
loc_FFF4EA64:
  ; XREF IN: 0xFFF4EA4D(Code_Near_Jump), 0xFFF4EA5B(Code_Near_Jump)
  FFF4EA64  0555F2FF          bsr.a   sub_FFF4DCB9  ; XREF OUT: 0xFFF4DCB9:sub_FFF4DCB9
  FFF4EA68  6101              cmp     #0, r1
  FFF4EA6A  2056              beq.b   loc_FFF4EAC0  ; XREF OUT: 0xFFF4EAC0:loc_FFF4EAC0
  FFF4EA6C  39A6FE            bsr.w   sub_FFF4E912  ; XREF OUT: 0xFFF4E912:sub_FFF4E912
  FFF4EA6F  6101              cmp     #0, r1
  FFF4EA71  214F              bne.b   loc_FFF4EAC0  ; XREF OUT: 0xFFF4EAC0:loc_FFF4EAC0
  FFF4EA73  FB42C8E90000      mov.l   #byte_E9C8, r4  ; XREF OUT: 0x0000E9C8:byte_E9C8
  FFF4EA79  5845              movu.b  [r4], r5
  FFF4EA7B  6135              cmp     #3, r5
  FFF4EA7D  2043              beq.b   loc_FFF4EAC0  ; XREF OUT: 0xFFF4EAC0:loc_FFF4EAC0
  FFF4EA7F  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF4EA85  5845              movu.b  [r4], r5
  FFF4EA87  6105              cmp     #0, r5
  FFF4EA89  2137              bne.b   loc_FFF4EAC0  ; XREF OUT: 0xFFF4EAC0:loc_FFF4EAC0
  FFF4EA8B  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF4EA91  F454              btst    #4, [r5].b
  FFF4EA93  212D              bne.b   loc_FFF4EAC0  ; XREF OUT: 0xFFF4EAC0:loc_FFF4EAC0
  FFF4EA95  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF4EA9B  EF56              mov.l   r5, r6
  FFF4EA9D  F457              btst    #7, [r5].b
  FFF4EA9F  17                beq.s   loc_FFF4EAA6  ; XREF OUT: 0xFFF4EAA6:loc_FFF4EAA6
  FFF4EAA0  F06F              bclr    #7, [r6].b
  FFF4EAA2  05B0B7FF          bsr.a   sub_FFF4A252  ; XREF OUT: 0xFFF4A252:sub_FFF4A252
loc_FFF4EAA6:
  ; XREF IN: 0xFFF4EA9F(Code_Near_Jump)
  FFF4EAA6  F466              btst    #6, [r6].b
  FFF4EAA8  200E              beq.b   loc_FFF4EAB6  ; XREF OUT: 0xFFF4EAB6:loc_FFF4EAB6
  FFF4EAAA  05F7F1FF          bsr.a   sub_FFF4DCA1  ; XREF OUT: 0xFFF4DCA1:sub_FFF4DCA1
  FFF4EAAE  6181              cmp     #8, r1
  FFF4EAB0  213F              bne.b   loc_FFF4EAEF  ; XREF OUT: 0xFFF4EAEF:loc_FFF4EAEF
  FFF4EAB2  F06E              bclr    #6, [r6].b
  FFF4EAB4  2E37              bra.b   loc_FFF4EAEB  ; XREF OUT: 0xFFF4EAEB:loc_FFF4EAEB
loc_FFF4EAB6:
  ; XREF IN: 0xFFF4EAA8(Code_Near_Jump)
  FFF4EAB6  05EBF1FF          bsr.a   sub_FFF4DCA1  ; XREF OUT: 0xFFF4DCA1:sub_FFF4DCA1
  FFF4EABA  6181              cmp     #8, r1
  FFF4EABC  212D              bne.b   loc_FFF4EAE9  ; XREF OUT: 0xFFF4EAE9:loc_FFF4EAE9
  FFF4EABE  2E31              bra.b   loc_FFF4EAEF  ; XREF OUT: 0xFFF4EAEF:loc_FFF4EAEF
loc_FFF4EAC0:
  ; XREF IN: 0xFFF4EA6A(Code_Near_Jump), 0xFFF4EA71(Code_Near_Jump), 0xFFF4EA7D(Code_Near_Jump), 0xFFF4EA89(Code_Near_Jump), 0xFFF4EA93(Code_Near_Jump)
  FFF4EAC0  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF4EAC6  EF56              mov.l   r5, r6
  FFF4EAC8  F457              btst    #7, [r5].b
  FFF4EACA  211C              bne.b   loc_FFF4EAE6  ; XREF OUT: 0xFFF4EAE6:loc_FFF4EAE6
  FFF4EACC  F067              bset    #7, [r6].b
  FFF4EACE  05FB5AFF          bsr.a   sub_FFF445C9  ; XREF OUT: 0xFFF445C9:sub_FFF445C9
  FFF4EAD2  05CA5AFF          bsr.a   sub_FFF4459C  ; XREF OUT: 0xFFF4459C:sub_FFF4459C
  FFF4EAD6  3919FE            bsr.w   sub_FFF4E8EF  ; XREF OUT: 0xFFF4E8EF:sub_FFF4E8EF
  FFF4EAD9  6101              cmp     #0, r1
  FFF4EADB  1F                bne.s   loc_FFF4EAE2  ; XREF OUT: 0xFFF4EAE2:loc_FFF4EAE2
  FFF4EADC  6601              mov.l   #0, r1
  FFF4EADE  05E579FF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
loc_FFF4EAE2:
  ; XREF IN: 0xFFF4EADB(Code_Near_Jump)
  FFF4EAE2  0570B7FF          bsr.a   sub_FFF4A252  ; XREF OUT: 0xFFF4A252:sub_FFF4A252
loc_FFF4EAE6:
  ; XREF IN: 0xFFF4EACA(Code_Near_Jump)
  FFF4EAE6  F466              btst    #6, [r6].b
  FFF4EAE8  1F                bne.s   loc_FFF4EAEF  ; XREF OUT: 0xFFF4EAEF:loc_FFF4EAEF
loc_FFF4EAE9:
  ; XREF IN: 0xFFF4EABC(Code_Near_Jump)
  FFF4EAE9  F066              bset    #6, [r6].b
loc_FFF4EAEB:
  ; XREF IN: 0xFFF4EAB4(Code_Near_Jump)
  FFF4EAEB  05DE5AFF          bsr.a   sub_FFF445C9  ; XREF OUT: 0xFFF445C9:sub_FFF445C9
loc_FFF4EAEF:
  ; XREF IN: 0xFFF4EAB0(Code_Near_Jump), 0xFFF4EABE(Code_Near_Jump), 0xFFF4EAE8(Code_Near_Jump)
  FFF4EAEF  3F6601            rtsd    #4, r6-r6
