; ============================================================================
; Function: sub_FFF4E101
; Address:  0xFFF4E101 - 0xFFF4E266 (size=357 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4E3BE (sub_FFF4E38A) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4E064 (sub_FFF4E064) [Code_Near_Call]
;   -> 0xFFF4F2FB (sub_FFF4F2FB) [Code_Near_Call]
;   -> 0xFFF4E09D (sub_FFF4E09D) [Code_Near_Call]
;   -> 0xFFF4E0D7 (sub_FFF4E0D7) [Code_Near_Call]
; ============================================================================

sub_FFF4E101:
  ; XREF IN: 0xFFF4E3BE(Code_Near_Call)
  FFF4E101  6E67              pushm   r6-r7
  FFF4E103  7100F0            add     #-10h, sp, sp
  FFF4E106  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF4E10C  5A45B105          movu.b  5B1h[r4], r5
  FFF4E110  6105              cmp     #0, r5
  FFF4E112  3B5101            bne.w   loc_FFF4E263  ; XREF OUT: 0xFFF4E263:loc_FFF4E263
  FFF4E115  FBF240C30000      mov.l   #byte_C340, r15  ; XREF OUT: 0x0000C340:byte_C340
  FFF4E11B  58F5              movu.b  [r15], r5
  FFF4E11D  6105              cmp     #0, r5
  FFF4E11F  206A              beq.b   loc_FFF4E189  ; XREF OUT: 0xFFF4E189:loc_FFF4E189
  FFF4E121  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4E127  B97D              movu.w  0Ah[r7], r5
  FFF4E129  7555BB            cmp     #-45h, r5
  FFF4E12C  205D              beq.b   loc_FFF4E189  ; XREF OUT: 0xFFF4E189:loc_FFF4E189
  FFF4E12E  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF4E134  5845              movu.b  [r4], r5
  FFF4E136  FD74C507          tst     #7, r5
  FFF4E13A  214F              bne.b   loc_FFF4E189  ; XREF OUT: 0xFFF4E189:loc_FFF4E189
  FFF4E13C  FB22F4E90000      mov.l   #byte_E9F4, r2  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF4E142  EF01              mov.l   sp, r1
  FFF4E144  05C69900          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF4E148  EF02              mov.l   sp, r2
  FFF4E14A  FB12D0D50000      mov.l   #byte_D5D0, r1  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF4E150  6673              mov.l   #7, r3
  FFF4E152  05A9D402          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E156  6101              cmp     #0, r1
  FFF4E158  2031              beq.b   loc_FFF4E189  ; XREF OUT: 0xFFF4E189:loc_FFF4E189
  FFF4E15A  FB2220CDF9FF      mov.l   #unk_FFF9CD20, r2  ; XREF OUT: 0xFFF9CD20:unk_FFF9CD20
  FFF4E160  EF01              mov.l   sp, r1
  FFF4E162  6673              mov.l   #7, r3
  FFF4E164  0597D402          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E168  6101              cmp     #0, r1
  FFF4E16A  201F              beq.b   loc_FFF4E189  ; XREF OUT: 0xFFF4E189:loc_FFF4E189
  FFF4E16C  EF02              mov.l   sp, r2
  FFF4E16E  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4E174  39F0FE            bsr.w   sub_FFF4E064  ; XREF OUT: 0xFFF4E064:sub_FFF4E064
  FFF4E177  05841100          bsr.a   sub_FFF4F2FB  ; XREF OUT: 0xFFF4F2FB:sub_FFF4F2FB
  FFF4E17B  B97D              movu.w  0Ah[r7], r5
  FFF4E17D  755583            cmp     #-7Dh, r5
  FFF4E180  19                bne.s   loc_FFF4E189  ; XREF OUT: 0xFFF4E189:loc_FFF4E189
  FFF4E181  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4E187  F054              bset    #4, [r5].b
loc_FFF4E189:
  ; XREF IN: 0xFFF4E11F(Code_Near_Jump), 0xFFF4E12C(Code_Near_Jump), 0xFFF4E13A(Code_Near_Jump), 0xFFF4E158(Code_Near_Jump), 0xFFF4E16A(Code_Near_Jump), 0xFFF4E180(Code_Near_Jump)
  FFF4E189  FBF240C30000      mov.l   #byte_C340, r15  ; XREF OUT: 0x0000C340:byte_C340
  FFF4E18F  59F501            movu.b  1[r15], r5
  FFF4E192  6105              cmp     #0, r5
  FFF4E194  3ACF00            beq.w   loc_FFF4E263  ; XREF OUT: 0xFFF4E263:loc_FFF4E263
  FFF4E197  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4E19D  B97D              movu.w  0Ah[r7], r5
  FFF4E19F  7555BC            cmp     #-44h, r5
  FFF4E1A2  3AC100            beq.w   loc_FFF4E263  ; XREF OUT: 0xFFF4E263:loc_FFF4E263
  FFF4E1A5  7555BD            cmp     #-43h, r5
  FFF4E1A8  3ABB00            beq.w   loc_FFF4E263  ; XREF OUT: 0xFFF4E263:loc_FFF4E263
  FFF4E1AB  755585            cmp     #-7Bh, r5
  FFF4E1AE  3AB500            beq.w   loc_FFF4E263  ; XREF OUT: 0xFFF4E263:loc_FFF4E263
  FFF4E1B1  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF4E1B7  5845              movu.b  [r4], r5
  FFF4E1B9  FD74C507          tst     #7, r5
  FFF4E1BD  3BA600            bne.w   loc_FFF4E263  ; XREF OUT: 0xFFF4E263:loc_FFF4E263
  FFF4E1C0  F446              btst    #6, [r4].b
  FFF4E1C2  3BA100            bne.w   loc_FFF4E263  ; XREF OUT: 0xFFF4E263:loc_FFF4E263
  FFF4E1C5  FB2208EA0000      mov.l   #byte_EA08, r2  ; XREF OUT: 0x0000EA08:byte_EA08
  FFF4E1CB  710108            add     #10h+var_8, sp, r1
  FFF4E1CE  053C9900          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF4E1D2  710208            add     #10h+var_8, sp, r2
  FFF4E1D5  FB12D7D50000      mov.l   #byte_D5D7, r1  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4E1DB  6673              mov.l   #7, r3
  FFF4E1DD  051ED402          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E1E1  6606              mov.l   #0, r6
  FFF4E1E3  6101              cmp     #0, r1
  FFF4E1E5  2027              beq.b   loc_FFF4E20C  ; XREF OUT: 0xFFF4E20C:loc_FFF4E20C
  FFF4E1E7  FB2220CDF9FF      mov.l   #unk_FFF9CD20, r2  ; XREF OUT: 0xFFF9CD20:unk_FFF9CD20
  FFF4E1ED  710108            add     #10h+var_8, sp, r1
  FFF4E1F0  6673              mov.l   #7, r3
  FFF4E1F2  0509D402          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E1F6  6101              cmp     #0, r1
  FFF4E1F8  2014              beq.b   loc_FFF4E20C  ; XREF OUT: 0xFFF4E20C:loc_FFF4E20C
  FFF4E1FA  710208            add     #10h+var_8, sp, r2
  FFF4E1FD  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4E203  399AFE            bsr.w   sub_FFF4E09D  ; XREF OUT: 0xFFF4E09D:sub_FFF4E09D
  FFF4E206  05F51000          bsr.a   sub_FFF4F2FB  ; XREF OUT: 0xFFF4F2FB:sub_FFF4F2FB
  FFF4E20A  6616              mov.l   #1, r6
loc_FFF4E20C:
  ; XREF IN: 0xFFF4E1E5(Code_Near_Jump), 0xFFF4E1F8(Code_Near_Jump)
  FFF4E20C  FB2200EA0000      mov.l   #byte_EA00, r2  ; XREF OUT: 0x0000EA00:byte_EA00
  FFF4E212  710108            add     #10h+var_8, sp, r1
  FFF4E215  05F59800          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF4E219  710208            add     #10h+var_8, sp, r2
  FFF4E21C  FB12DED50000      mov.l   #byte_D5DE, r1  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF4E222  6673              mov.l   #7, r3
  FFF4E224  05D7D302          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E228  6101              cmp     #0, r1
  FFF4E22A  2027              beq.b   loc_FFF4E251  ; XREF OUT: 0xFFF4E251:loc_FFF4E251
  FFF4E22C  FB2220CDF9FF      mov.l   #unk_FFF9CD20, r2  ; XREF OUT: 0xFFF9CD20:unk_FFF9CD20
  FFF4E232  710108            add     #10h+var_8, sp, r1
  FFF4E235  6673              mov.l   #7, r3
  FFF4E237  05C4D302          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E23B  6101              cmp     #0, r1
  FFF4E23D  2014              beq.b   loc_FFF4E251  ; XREF OUT: 0xFFF4E251:loc_FFF4E251
  FFF4E23F  710208            add     #10h+var_8, sp, r2
  FFF4E242  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4E248  398FFE            bsr.w   sub_FFF4E0D7  ; XREF OUT: 0xFFF4E0D7:sub_FFF4E0D7
  FFF4E24B  05B01000          bsr.a   sub_FFF4F2FB  ; XREF OUT: 0xFFF4F2FB:sub_FFF4F2FB
  FFF4E24F  6616              mov.l   #1, r6
loc_FFF4E251:
  ; XREF IN: 0xFFF4E22A(Code_Near_Jump), 0xFFF4E23D(Code_Near_Jump)
  FFF4E251  6106              cmp     #0, r6
  FFF4E253  2010              beq.b   loc_FFF4E263  ; XREF OUT: 0xFFF4E263:loc_FFF4E263
  FFF4E255  B97D              movu.w  0Ah[r7], r5
  FFF4E257  755583            cmp     #-7Dh, r5
  FFF4E25A  19                bne.s   loc_FFF4E263  ; XREF OUT: 0xFFF4E263:loc_FFF4E263
  FFF4E25B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4E261  F054              bset    #4, [r5].b
loc_FFF4E263:
  ; XREF IN: 0xFFF4E112(Code_Near_Jump), 0xFFF4E194(Code_Near_Jump), 0xFFF4E1A2(Code_Near_Jump), 0xFFF4E1A8(Code_Near_Jump), 0xFFF4E1AE(Code_Near_Jump), 0xFFF4E1BD(Code_Near_Jump), 0xFFF4E1C2(Code_Near_Jump), 0xFFF4E253(Code_Near_Jump), ... (+1)
  FFF4E263  3F6706            rtsd    #18h, r6-r7
