; ============================================================================
; Function: sub_FFF63FA0
; Address:  0xFFF63FA0 - 0xFFF64029 (size=137 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63DC9 (sub_FFF63D4F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF63AAA (sub_FFF63AAA) [Code_Near_Call]
;   -> 0xFFF652BD (sub_FFF652BD) [Code_Near_Call]
; ============================================================================

sub_FFF63FA0:
  ; XREF IN: 0xFFF63DC9(Code_Near_Call)
  FFF63FA0  6E67              pushm   r6-r7
  FFF63FA2  EF17              mov.l   r1, r7
  FFF63FA4  EC11              mov.l   [r1], r1
  FFF63FA6  EF26              mov.l   r2, r6
  FFF63FA8  7501FF            cmp     #-1, r1
  FFF63FAB  200C              beq.b   loc_FFF63FB7  ; XREF OUT: 0xFFF63FB7:loc_FFF63FB7
  FFF63FAD  EF32              mov.l   r3, r2
  FFF63FAF  EF43              mov.l   r4, r3
  FFF63FB1  39F9FA            bsr.w   sub_FFF63AAA  ; XREF OUT: 0xFFF63AAA:sub_FFF63AAA
  FFF63FB4  C361              mov.b   r1, [r6]
  FFF63FB6  0C                bra.s   loc_FFF63FBA  ; XREF OUT: 0xFFF63FBA:loc_FFF63FBA
loc_FFF63FB7:
  ; XREF IN: 0xFFF63FAB(Code_Near_Jump)
  FFF63FB7  F86400            mov.b   #0, [r6]
loc_FFF63FBA:
  ; XREF IN: 0xFFF63FB6(Code_Near_Jump)
  FFF63FBA  FB420D1A0100      mov.l   #byte_11A0D, r4  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF63FC0  5845              movu.b  [r4], r5
  FFF63FC2  6105              cmp     #0, r5
  FFF63FC4  15                beq.s   loc_FFF63FC9  ; XREF OUT: 0xFFF63FC9:loc_FFF63FC9
  FFF63FC5  6135              cmp     #3, r5
  FFF63FC7  2142              bne.b   loc_FFF64009  ; XREF OUT: 0xFFF64009:loc_FFF64009
loc_FFF63FC9:
  ; XREF IN: 0xFFF63FC4(Code_Near_Jump)
  FFF63FC9  FBF21C78F8FF      mov.l   #unk_FFF8781C, r15  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF63FCF  EDF409            mov.l   24h[r15], r4
  FFF63FD2  AB45              mov.l   30h[r4], r5
  FFF63FD4  6105              cmp     #0, r5
  FFF63FD6  2915              blt.b   loc_FFF63FEB  ; XREF OUT: 0xFFF63FEB:loc_FFF63FEB
  FFF63FD8  F9442C02          mov.b   #2, 2Ch[r4]
  FFF63FDC  EDF109            mov.l   24h[r15], r1
  FFF63FDF  FB3299180100      mov.l   #byte_11899, r3  ; XREF OUT: 0x00011899:byte_11899
  FFF63FE5  6612              mov.l   #1, r2
  FFF63FE7  05D61200          bsr.a   sub_FFF652BD  ; XREF OUT: 0xFFF652BD:sub_FFF652BD
loc_FFF63FEB:
  ; XREF IN: 0xFFF63FD6(Code_Near_Jump)
  FFF63FEB  FBF21C78F8FF      mov.l   #unk_FFF8781C, r15  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF63FF1  EDF40A            mov.l   28h[r15], r4
  FFF63FF4  AB45              mov.l   30h[r4], r5
  FFF63FF6  6105              cmp     #0, r5
  FFF63FF8  2911              blt.b   loc_FFF64009  ; XREF OUT: 0xFFF64009:loc_FFF64009
  FFF63FFA  F9442C02          mov.b   #2, 2Ch[r4]
  FFF63FFE  6603              mov.l   #0, r3
  FFF64000  EDF10A            mov.l   28h[r15], r1
  FFF64003  EF32              mov.l   r3, r2
  FFF64005  05B81200          bsr.a   sub_FFF652BD  ; XREF OUT: 0xFFF652BD:sub_FFF652BD
loc_FFF64009:
  ; XREF IN: 0xFFF63FC7(Code_Near_Jump), 0xFFF63FF8(Code_Near_Jump)
  FFF64009  F876FF            mov.l   #-1, [r7]
  FFF6400C  CC65              mov.b   [r6], r5
  FFF6400E  6105              cmp     #0, r5
  FFF64010  2111              bne.b   loc_FFF64021  ; XREF OUT: 0xFFF64021:loc_FFF64021
  FFF64012  FB4214180000      mov.l   #byte_1814, r4  ; XREF OUT: 0x00001814:byte_1814
  FFF64018  EC45              mov.l   [r4], r5
  FFF6401A  F954BA01          mov.b   #1, 0BAh[r5]
  FFF6401E  3F6702            rtsd    #8, r6-r7
loc_FFF64021:
  ; XREF IN: 0xFFF64010(Code_Near_Jump)
  FFF64021  A88D              mov.l   arg_0[sp], r5
  FFF64023  F85401            mov.b   #1, [r5]
  FFF64026  3F6702            rtsd    #8, r6-r7
