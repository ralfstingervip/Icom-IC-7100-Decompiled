; ============================================================================
; Function: sub_FFF5F1C9
; Address:  0xFFF5F1C9 - 0xFFF5F2D9 (size=272 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5F398 (sub_FFF5F2D9) [Code_Near_Call]
;   <- 0xFFF5F39D (sub_FFF5F2D9) [Code_Near_Call]
;   <- 0xFFF5F3A2 (sub_FFF5F2D9) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF6D896 (sub_FFF6D896) [Code_Near_Call]
;   -> 0xFFF6D89D (sub_FFF6D89D) [Code_Near_Call]
;   -> 0xFFF6EC05 (sub_FFF6EC05) [Code_Near_Call]
;   -> 0xFFF6EC0C (sub_FFF6EC0C) [Code_Near_Call]
;   -> 0xFFF6FE31 (sub_FFF6FE31) [Code_Near_Call]
;   -> 0xFFF6FE38 (sub_FFF6FE38) [Code_Near_Call]
;   -> 0xFFF6142D (sub_FFF6142D) [Code_Near_Call]
;   -> 0xFFF6FE2A (sub_FFF6FE2A) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9F00B: 'C:\\IC-7100\\RxLog'
;   0xFFF9EFF9: 'C:\\IC-7100\\QsoLog'
;   0xFFF9F02E: 'C:\\IC-7100\\Decode\\Rtty'
; ============================================================================

sub_FFF5F1C9:
  ; XREF IN: 0xFFF5F398(Code_Near_Call), 0xFFF5F39D(Code_Near_Call), 0xFFF5F3A2(Code_Near_Call)
  FFF5F1C9  6E6A              pushm   r6-r10
  FFF5F1CB  720078FF          add     #-88h, sp, sp
  FFF5F1CF  5B17              movu.b  r1, r7
  FFF5F1D1  6107              cmp     #0, r7
  FFF5F1D3  2111              bne.b   loc_FFF5F1E4  ; XREF OUT: 0xFFF5F1E4:loc_FFF5F1E4
  FFF5F1D5  EF01              mov.l   sp, r1
  FFF5F1D7  FB220BF0F9FF      mov.l   #aCIc7100Rxlog_0, r2; "C:\\IC-7100\\RxLog"  ; XREF OUT: 0xFFF9F00B:aCIc7100Rxlog_0
  FFF5F1DD  754311            mov.l   #11h, r3
  FFF5F1E0  7F87              smovu
  FFF5F1E2  2E20              bra.b   loc_FFF5F202  ; XREF OUT: 0xFFF5F202:loc_FFF5F202
loc_FFF5F1E4:
  ; XREF IN: 0xFFF5F1D3(Code_Near_Jump)
  FFF5F1E4  EF01              mov.l   sp, r1
  FFF5F1E6  6117              cmp     #1, r7
  FFF5F1E8  210F              bne.b   loc_FFF5F1F7  ; XREF OUT: 0xFFF5F1F7:loc_FFF5F1F7
  FFF5F1EA  FB22F9EFF9FF      mov.l   #aCIc7100Qsolog_0, r2; "C:\\IC-7100\\QsoLog"  ; XREF OUT: 0xFFF9EFF9:aCIc7100Qsolog_0
  FFF5F1F0  754312            mov.l   #12h, r3
  FFF5F1F3  7F87              smovu
  FFF5F1F5  2E0D              bra.b   loc_FFF5F202  ; XREF OUT: 0xFFF5F202:loc_FFF5F202
loc_FFF5F1F7:
  ; XREF IN: 0xFFF5F1E8(Code_Near_Jump)
  FFF5F1F7  FB222EF0F9FF      mov.l   #aCIc7100DecodeR_0, r2; "C:\\IC-7100\\Decode\\Rtty"  ; XREF OUT: 0xFFF9F02E:aCIc7100DecodeR_0
  FFF5F1FD  754317            mov.l   #17h, r3
  FFF5F200  7F87              smovu
loc_FFF5F202:
  ; XREF IN: 0xFFF5F1E2(Code_Near_Jump), 0xFFF5F1F5(Code_Near_Jump)
  FFF5F202  71014C            add     #88h+var_3C, sp, r1
  FFF5F205  39F5DB            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5F208  71034C            add     #88h+var_3C, sp, r3
  FFF5F20B  72028400          add     #88h+var_4, sp, r2
  FFF5F20F  EF01              mov.l   sp, r1
  FFF5F211  39CC21            bsr.w   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF5F214  754244            mov.l   #44h, r2 ; 'D'
  FFF5F217  3947DD            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5F21A  EF16              mov.l   r1, r6
  FFF5F21C  7501FB            cmp     #-5, r1
  FFF5F21F  3AB500            beq.w   loc_FFF5F2D4  ; XREF OUT: 0xFFF5F2D4:loc_FFF5F2D4
  FFF5F222  6106              cmp     #0, r6
  FFF5F224  3BB000            bne.w   loc_FFF5F2D4  ; XREF OUT: 0xFFF5F2D4:loc_FFF5F2D4
  FFF5F227  710A40            add     #88h+var_48, sp, r10
  FFF5F22A  710944            add     #88h+var_44, sp, r9
  FFF5F22D  710848            add     #88h+var_40, sp, r8
  FFF5F230  6107              cmp     #0, r7
  FFF5F232  211C              bne.b   loc_FFF5F24E  ; XREF OUT: 0xFFF5F24E:loc_FFF5F24E
  FFF5F234  0562E600          bsr.a   sub_FFF6D896  ; XREF OUT: 0xFFF6D896:sub_FFF6D896
  FFF5F238  EF16              mov.l   r1, r6
  FFF5F23A  0563E600          bsr.a   sub_FFF6D89D  ; XREF OUT: 0xFFF6D89D:sub_FFF6D89D
  FFF5F23E  6605              mov.l   #0, r5
  FFF5F240  7EA5              push.l  r5
  FFF5F242  7EA1              push.l  r1
  FFF5F244  7EA6              push.l  r6
  FFF5F246  6040              sub     #4, sp
  FFF5F248  F8090206          mov.w   #602h, 98h+var_98[sp]
  FFF5F24C  2E65              bra.b   loc_FFF5F2B1  ; XREF OUT: 0xFFF5F2B1:loc_FFF5F2B1
loc_FFF5F24E:
  ; XREF IN: 0xFFF5F232(Code_Near_Jump)
  FFF5F24E  6117              cmp     #1, r7
  FFF5F250  211C              bne.b   loc_FFF5F26C  ; XREF OUT: 0xFFF5F26C:loc_FFF5F26C
  FFF5F252  05B3F900          bsr.a   sub_FFF6EC05  ; XREF OUT: 0xFFF6EC05:sub_FFF6EC05
  FFF5F256  EF16              mov.l   r1, r6
  FFF5F258  05B4F900          bsr.a   sub_FFF6EC0C  ; XREF OUT: 0xFFF6EC0C:sub_FFF6EC0C
  FFF5F25C  6605              mov.l   #0, r5
  FFF5F25E  7EA5              push.l  r5
  FFF5F260  7EA1              push.l  r1
  FFF5F262  7EA6              push.l  r6
  FFF5F264  6040              sub     #4, sp
  FFF5F266  F8090205          mov.w   #502h, 98h+var_98[sp]
  FFF5F26A  2E47              bra.b   loc_FFF5F2B1  ; XREF OUT: 0xFFF5F2B1:loc_FFF5F2B1
loc_FFF5F26C:
  ; XREF IN: 0xFFF5F250(Code_Near_Jump)
  FFF5F26C  05C50B01          bsr.a   sub_FFF6FE31  ; XREF OUT: 0xFFF6FE31:sub_FFF6FE31
  FFF5F270  EF16              mov.l   r1, r6
  FFF5F272  05C60B01          bsr.a   sub_FFF6FE38  ; XREF OUT: 0xFFF6FE38:sub_FFF6FE38
  FFF5F276  6605              mov.l   #0, r5
  FFF5F278  7EA5              push.l  r5
  FFF5F27A  7EA1              push.l  r1
  FFF5F27C  7EA6              push.l  r6
  FFF5F27E  6040              sub     #4, sp
  FFF5F280  ED0125            mov.l   98h+var_4[sp], r1
  FFF5F283  F8090207          mov.w   #702h, 98h+var_98[sp]
  FFF5F287  EFA2              mov.l   r10, r2
  FFF5F289  EF93              mov.l   r9, r3
  FFF5F28B  EF84              mov.l   r8, r4
  FFF5F28D  39A021            bsr.w   sub_FFF6142D  ; XREF OUT: 0xFFF6142D:sub_FFF6142D
  FFF5F290  710010            add     #10h, sp, sp
  FFF5F293  754244            mov.l   #44h, r2 ; 'D'
  FFF5F296  39C8DC            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5F299  05910B01          bsr.a   sub_FFF6FE2A  ; XREF OUT: 0xFFF6FE2A:sub_FFF6FE2A
  FFF5F29D  EF16              mov.l   r1, r6
  FFF5F29F  05990B01          bsr.a   sub_FFF6FE38  ; XREF OUT: 0xFFF6FE38:sub_FFF6FE38
  FFF5F2A3  6605              mov.l   #0, r5
  FFF5F2A5  7EA5              push.l  r5
  FFF5F2A7  7EA1              push.l  r1
  FFF5F2A9  7EA6              push.l  r6
  FFF5F2AB  6040              sub     #4, sp
  FFF5F2AD  F8090208          mov.w   #802h, 98h+var_98[sp]
loc_FFF5F2B1:
  ; XREF IN: 0xFFF5F24C(Code_Near_Jump), 0xFFF5F26A(Code_Near_Jump)
  FFF5F2B1  ED0125            mov.l   98h+var_4[sp], r1
  FFF5F2B4  EFA2              mov.l   r10, r2
  FFF5F2B6  EF93              mov.l   r9, r3
  FFF5F2B8  EF84              mov.l   r8, r4
  FFF5F2BA  397321            bsr.w   sub_FFF6142D  ; XREF OUT: 0xFFF6142D:sub_FFF6142D
  FFF5F2BD  710010            add     #10h, sp, sp
  FFF5F2C0  754244            mov.l   #44h, r2 ; 'D'
  FFF5F2C3  399BDC            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5F2C6  EF16              mov.l   r1, r6
  FFF5F2C8  ED0121            mov.l   88h+var_4[sp], r1
  FFF5F2CB  393A21            bsr.w   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF5F2CE  754244            mov.l   #44h, r2 ; 'D'
  FFF5F2D1  398DDC            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
loc_FFF5F2D4:
  ; XREF IN: 0xFFF5F21F(Code_Near_Jump), 0xFFF5F224(Code_Near_Jump)
  FFF5F2D4  EF61              mov.l   r6, r1
  FFF5F2D6  3F6A27            rtsd    #9Ch, r6-r10
