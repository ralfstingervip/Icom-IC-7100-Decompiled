; ============================================================================
; Function: sub_FFF6357E
; Address:  0xFFF6357E - 0xFFF636E1 (size=355 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF63965 (sub_FFF6386A) [Code_Near_Call]
;   <- 0xFFF63972 (sub_FFF6386A) [Code_Near_Call]
;   <- 0xFFF6397F (sub_FFF6386A) [Code_Near_Call]
; Callees (18):
;   -> 0xFFF6D88B (sub_FFF6D88B) [Code_Near_Call]
;   -> 0xFFF6EBFA (sub_FFF6EBFA) [Code_Near_Call]
;   -> 0xFFF6FE16 (sub_FFF6FE16) [Code_Near_Call]
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
;   -> 0xFFF6D896 (sub_FFF6D896) [Code_Near_Call]
;   -> 0xFFF6D89D (sub_FFF6D89D) [Code_Near_Call]
;   -> 0xFFF6EC05 (sub_FFF6EC05) [Code_Near_Call]
;   -> 0xFFF6EC0C (sub_FFF6EC0C) [Code_Near_Call]
;   -> 0xFFF6FE2A (sub_FFF6FE2A) [Code_Near_Call]
;   -> 0xFFF6FE38 (sub_FFF6FE38) [Code_Near_Call]
;   -> 0xFFF6142D (sub_FFF6142D) [Code_Near_Call]
;   -> 0xFFF6FE31 (sub_FFF6FE31) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
;   -> 0xFFF6D8F9 (sub_FFF6D8F9) [Code_Near_Call]
;   -> 0xFFF6EC68 (sub_FFF6EC68) [Code_Near_Call]
;   -> 0xFFF6FECE (sub_FFF6FECE) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9F0E9: 'C:\\IC-7100\\RxLog'
;   0xFFF9F0FA: 'C:\\IC-7100\\QsoLog'
;   0xFFF9F10C: 'C:\\IC-7100\\Decode\\Rtty'
; ============================================================================

sub_FFF6357E:
  ; XREF IN: 0xFFF63965(Code_Near_Call), 0xFFF63972(Code_Near_Call), 0xFFF6397F(Code_Near_Call)
  FFF6357E  6E6A              pushm   r6-r10
  FFF63580  7100BC            add     #-44h, sp, sp
  FFF63583  5B1A              movu.b  r1, r10
  FFF63585  6606              mov.l   #0, r6
  FFF63587  610A              cmp     #0, r10
  FFF63589  2115              bne.b   loc_FFF6359E  ; XREF OUT: 0xFFF6359E:loc_FFF6359E
  FFF6358B  0500A300          bsr.a   sub_FFF6D88B  ; XREF OUT: 0xFFF6D88B:sub_FFF6D88B
  FFF6358F  EF01              mov.l   sp, r1
  FFF63591  FB22E9F0F9FF      mov.l   #aCIc7100Rxlog_3, r2; "C:\\IC-7100\\RxLog"  ; XREF OUT: 0xFFF9F0E9:aCIc7100Rxlog_3
  FFF63597  754311            mov.l   #11h, r3
  FFF6359A  7F87              smovu
  FFF6359C  2E2A              bra.b   loc_FFF635C6  ; XREF OUT: 0xFFF635C6:loc_FFF635C6
loc_FFF6359E:
  ; XREF IN: 0xFFF63589(Code_Near_Jump)
  FFF6359E  611A              cmp     #1, r10
  FFF635A0  2115              bne.b   loc_FFF635B5  ; XREF OUT: 0xFFF635B5:loc_FFF635B5
  FFF635A2  0558B600          bsr.a   sub_FFF6EBFA  ; XREF OUT: 0xFFF6EBFA:sub_FFF6EBFA
  FFF635A6  EF01              mov.l   sp, r1
  FFF635A8  FB22FAF0F9FF      mov.l   #aCIc7100Qsolog_3, r2; "C:\\IC-7100\\QsoLog"  ; XREF OUT: 0xFFF9F0FA:aCIc7100Qsolog_3
  FFF635AE  754312            mov.l   #12h, r3
  FFF635B1  7F87              smovu
  FFF635B3  2E13              bra.b   loc_FFF635C6  ; XREF OUT: 0xFFF635C6:loc_FFF635C6
loc_FFF635B5:
  ; XREF IN: 0xFFF635A0(Code_Near_Jump)
  FFF635B5  0561C800          bsr.a   sub_FFF6FE16  ; XREF OUT: 0xFFF6FE16:sub_FFF6FE16
  FFF635B9  EF01              mov.l   sp, r1
  FFF635BB  FB220CF1F9FF      mov.l   #aCIc7100DecodeR_3, r2; "C:\\IC-7100\\Decode\\Rtty"  ; XREF OUT: 0xFFF9F10C:aCIc7100DecodeR_3
  FFF635C1  754317            mov.l   #17h, r3
  FFF635C4  7F87              smovu
loc_FFF635C6:
  ; XREF IN: 0xFFF6359C(Code_Near_Jump), 0xFFF635B3(Code_Near_Jump)
  FFF635C6  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF635CC  5845              movu.b  [r4], r5
  FFF635CE  6105              cmp     #0, r5
  FFF635D0  3B0C01            bne.w   loc_FFF636DC  ; XREF OUT: 0xFFF636DC:loc_FFF636DC
  FFF635D3  FB12D0190000      mov.l   #byte_19D0, r1  ; XREF OUT: 0x000019D0:byte_19D0
  FFF635D9  052198FF          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF635DD  FB32D0190000      mov.l   #byte_19D0, r3  ; XREF OUT: 0x000019D0:byte_19D0
  FFF635E3  710240            add     #44h+var_4, sp, r2
  FFF635E6  EF01              mov.l   sp, r1
  FFF635E8  05F5DDFF          bsr.a   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF635EC  754244            mov.l   #44h, r2 ; 'D'
  FFF635EF  3928F2            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF635F2  EF16              mov.l   r1, r6
  FFF635F4  7501FB            cmp     #-5, r1
  FFF635F7  1E                bne.s   loc_FFF635FD  ; XREF OUT: 0xFFF635FD:loc_FFF635FD
  FFF635F8  6606              mov.l   #0, r6
  FFF635FA  38E200            bra.w   loc_FFF636DC  ; XREF OUT: 0xFFF636DC:loc_FFF636DC
loc_FFF635FD:
  ; XREF IN: 0xFFF635F7(Code_Near_Jump)
  FFF635FD  6106              cmp     #0, r6
  FFF635FF  3BD400            bne.w   loc_FFF636D3  ; XREF OUT: 0xFFF636D3:loc_FFF636D3
  FFF63602  FB9244190000      mov.l   #byte_1944, r9  ; XREF OUT: 0x00001944:byte_1944
  FFF63608  FB8248190000      mov.l   #byte_1948, r8  ; XREF OUT: 0x00001948:byte_1948
  FFF6360E  FB724C190000      mov.l   #byte_194C, r7  ; XREF OUT: 0x0000194C:byte_194C
  FFF63614  610A              cmp     #0, r10
  FFF63616  211C              bne.b   loc_FFF63632  ; XREF OUT: 0xFFF63632:loc_FFF63632
  FFF63618  057EA200          bsr.a   sub_FFF6D896  ; XREF OUT: 0xFFF6D896:sub_FFF6D896
  FFF6361C  EF16              mov.l   r1, r6
  FFF6361E  057FA200          bsr.a   sub_FFF6D89D  ; XREF OUT: 0xFFF6D89D:sub_FFF6D89D
  FFF63622  6605              mov.l   #0, r5
  FFF63624  7EA5              push.l  r5
  FFF63626  7EA1              push.l  r1
  FFF63628  7EA6              push.l  r6
  FFF6362A  6040              sub     #4, sp
  FFF6362C  F8090206          mov.w   #602h, 54h+var_54[sp]
  FFF63630  2E65              bra.b   loc_FFF63695  ; XREF OUT: 0xFFF63695:loc_FFF63695
loc_FFF63632:
  ; XREF IN: 0xFFF63616(Code_Near_Jump)
  FFF63632  611A              cmp     #1, r10
  FFF63634  211C              bne.b   loc_FFF63650  ; XREF OUT: 0xFFF63650:loc_FFF63650
  FFF63636  05CFB500          bsr.a   sub_FFF6EC05  ; XREF OUT: 0xFFF6EC05:sub_FFF6EC05
  FFF6363A  EF16              mov.l   r1, r6
  FFF6363C  05D0B500          bsr.a   sub_FFF6EC0C  ; XREF OUT: 0xFFF6EC0C:sub_FFF6EC0C
  FFF63640  6605              mov.l   #0, r5
  FFF63642  7EA5              push.l  r5
  FFF63644  7EA1              push.l  r1
  FFF63646  7EA6              push.l  r6
  FFF63648  6040              sub     #4, sp
  FFF6364A  F8090205          mov.w   #502h, 54h+var_54[sp]
  FFF6364E  2E47              bra.b   loc_FFF63695  ; XREF OUT: 0xFFF63695:loc_FFF63695
loc_FFF63650:
  ; XREF IN: 0xFFF63634(Code_Near_Jump)
  FFF63650  05DAC700          bsr.a   sub_FFF6FE2A  ; XREF OUT: 0xFFF6FE2A:sub_FFF6FE2A
  FFF63654  EF16              mov.l   r1, r6
  FFF63656  05E2C700          bsr.a   sub_FFF6FE38  ; XREF OUT: 0xFFF6FE38:sub_FFF6FE38
  FFF6365A  6605              mov.l   #0, r5
  FFF6365C  7EA5              push.l  r5
  FFF6365E  7EA1              push.l  r1
  FFF63660  7EA6              push.l  r6
  FFF63662  6040              sub     #4, sp
  FFF63664  AD01              mov.l   54h+var_4[sp], r1
  FFF63666  F8090208          mov.w   #802h, 54h+var_54[sp]
  FFF6366A  EF92              mov.l   r9, r2
  FFF6366C  EF83              mov.l   r8, r3
  FFF6366E  EF74              mov.l   r7, r4
  FFF63670  05BDDDFF          bsr.a   sub_FFF6142D  ; XREF OUT: 0xFFF6142D:sub_FFF6142D
  FFF63674  710010            add     #10h, sp, sp
  FFF63677  754244            mov.l   #44h, r2 ; 'D'
  FFF6367A  399DF1            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF6367D  05B4C700          bsr.a   sub_FFF6FE31  ; XREF OUT: 0xFFF6FE31:sub_FFF6FE31
  FFF63681  EF16              mov.l   r1, r6
  FFF63683  05B5C700          bsr.a   sub_FFF6FE38  ; XREF OUT: 0xFFF6FE38:sub_FFF6FE38
  FFF63687  6605              mov.l   #0, r5
  FFF63689  7EA5              push.l  r5
  FFF6368B  7EA1              push.l  r1
  FFF6368D  7EA6              push.l  r6
  FFF6368F  6040              sub     #4, sp
  FFF63691  F8090207          mov.w   #702h, 54h+var_54[sp]
loc_FFF63695:
  ; XREF IN: 0xFFF63630(Code_Near_Jump), 0xFFF6364E(Code_Near_Jump)
  FFF63695  AD01              mov.l   54h+var_4[sp], r1
  FFF63697  EF92              mov.l   r9, r2
  FFF63699  EF83              mov.l   r8, r3
  FFF6369B  EF74              mov.l   r7, r4
  FFF6369D  0590DDFF          bsr.a   sub_FFF6142D  ; XREF OUT: 0xFFF6142D:sub_FFF6142D
  FFF636A1  710010            add     #10h, sp, sp
  FFF636A4  754244            mov.l   #44h, r2 ; 'D'
  FFF636A7  3970F1            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF636AA  EF16              mov.l   r1, r6
  FFF636AC  AC01              mov.l   44h+var_4[sp], r1
  FFF636AE  0557DDFF          bsr.a   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF636B2  754244            mov.l   #44h, r2 ; 'D'
  FFF636B5  3962F1            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF636B8  6106              cmp     #0, r6
  FFF636BA  2119              bne.b   loc_FFF636D3  ; XREF OUT: 0xFFF636D3:loc_FFF636D3
  FFF636BC  610A              cmp     #0, r10
  FFF636BE  1F                bne.s   loc_FFF636C5  ; XREF OUT: 0xFFF636C5:loc_FFF636C5
  FFF636BF  053AA200          bsr.a   sub_FFF6D8F9  ; XREF OUT: 0xFFF6D8F9:sub_FFF6D8F9
  FFF636C3  2E19              bra.b   loc_FFF636DC  ; XREF OUT: 0xFFF636DC:loc_FFF636DC
loc_FFF636C5:
  ; XREF IN: 0xFFF636BE(Code_Near_Jump)
  FFF636C5  611A              cmp     #1, r10
  FFF636C7  1F                bne.s   loc_FFF636CE  ; XREF OUT: 0xFFF636CE:loc_FFF636CE
  FFF636C8  05A0B500          bsr.a   sub_FFF6EC68  ; XREF OUT: 0xFFF6EC68:sub_FFF6EC68
  FFF636CC  2E10              bra.b   loc_FFF636DC  ; XREF OUT: 0xFFF636DC:loc_FFF636DC
loc_FFF636CE:
  ; XREF IN: 0xFFF636C7(Code_Near_Jump)
  FFF636CE  0500C800          bsr.a   sub_FFF6FECE  ; XREF OUT: 0xFFF6FECE:sub_FFF6FECE
  FFF636D2  0A                bra.s   loc_FFF636DC  ; XREF OUT: 0xFFF636DC:loc_FFF636DC
loc_FFF636D3:
  ; XREF IN: 0xFFF635FF(Code_Near_Jump), 0xFFF636BA(Code_Near_Jump)
  FFF636D3  FB42271A0100      mov.l   #byte_11A27, r4  ; XREF OUT: 0x00011A27:byte_11A27
  FFF636D9  F84401            mov.b   #1, [r4]
loc_FFF636DC:
  ; XREF IN: 0xFFF635D0(Code_Near_Jump), 0xFFF635FA(Code_Near_Jump), 0xFFF636C3(Code_Near_Jump), 0xFFF636CC(Code_Near_Jump), 0xFFF636D2(Code_Near_Jump)
  FFF636DC  EF61              mov.l   r6, r1
  FFF636DE  3F6A16            rtsd    #58h, r6-r10
