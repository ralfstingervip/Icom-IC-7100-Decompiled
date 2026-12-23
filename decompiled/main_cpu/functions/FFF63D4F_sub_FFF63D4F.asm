; ============================================================================
; Function: sub_FFF63D4F
; Address:  0xFFF63D4F - 0xFFF63E27 (size=216 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43090 (sub_FFF43090) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF0068C (sub_FFF0068C) [Code_Near_Call]
;   -> 0xFFF63E27 (sub_FFF63E27) [Code_Near_Call]
;   -> 0xFFF63FA0 (sub_FFF63FA0) [Code_Near_Call]
;   -> 0xFFF64029 (sub_FFF64029) [Code_Near_Call]
;   -> 0xFFF6408C (sub_FFF6408C) [Code_Near_Call]
;   -> 0xFFF63CF6 (sub_FFF63CF6) [Code_Near_Call]
;   -> 0xFFF6386A (sub_FFF6386A) [Code_Near_Call]
;   -> 0xFFF641EA (sub_FFF641EA) [Code_Near_Call]
;   -> 0xFFF64167 (sub_FFF64167) [Code_Near_Call]
; ============================================================================

sub_FFF63D4F:
  ; XREF IN: 0xFFF43090(Code_Near_Call)
  FFF63D4F  7100DC            add     #-24h, sp, sp
  FFF63D52  6605              mov.l   #0, r5
  FFF63D54  A185              mov.l   r5, 24h+var_C[sp]
  FFF63D56  8705              mov.b   r5, 24h+var_8[sp]
  FFF63D58  A105              mov.l   r5, 24h+var_14[sp]
  FFF63D5A  A00D              mov.l   r5, 24h+var_20[sp]
  FFF63D5C  F90608FF          mov.l   #-1, 24h+var_4[sp]
  FFF63D60  EF06              mov.l   sp, r6
loc_FFF63D62:
  ; XREF IN: 0xFFF63E24(Code_Near_Jump)
  FFF63D62  6681              mov.l   #8, r1
  FFF63D64  0528C9F9          bsr.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
  FFF63D68  6605              mov.l   #0, r5
  FFF63D6A  FBE2A9160100      mov.l   #byte_116A9, r14  ; XREF OUT: 0x000116A9:byte_116A9
  FFF63D70  8205              mov.b   r5, 24h+var_1C[sp]
  FFF63D72  8305              mov.b   r5, 24h+var_18[sp]
  FFF63D74  CCE5              mov.b   [r14], r5
  FFF63D76  6115              cmp     #1, r5
  FFF63D78  201E              beq.b   loc_FFF63D96  ; XREF OUT: 0xFFF63D96:loc_FFF63D96
  FFF63D7A  6125              cmp     #2, r5
  FFF63D7C  203C              beq.b   loc_FFF63DB8  ; XREF OUT: 0xFFF63DB8:loc_FFF63DB8
  FFF63D7E  6135              cmp     #3, r5
  FFF63D80  2050              beq.b   loc_FFF63DD0  ; XREF OUT: 0xFFF63DD0:loc_FFF63DD0
  FFF63D82  6145              cmp     #4, r5
  FFF63D84  2067              beq.b   loc_FFF63DEB  ; XREF OUT: 0xFFF63DEB:loc_FFF63DEB
  FFF63D86  6155              cmp     #5, r5
  FFF63D88  207E              beq.b   loc_FFF63E06  ; XREF OUT: 0xFFF63E06:loc_FFF63E06
  FFF63D8A  6165              cmp     #6, r5
  FFF63D8C  207E              beq.b   loc_FFF63E0A  ; XREF OUT: 0xFFF63E0A:loc_FFF63E0A
  FFF63D8E  6175              cmp     #7, r5
  FFF63D90  3A8000            beq.w   loc_FFF63E10  ; XREF OUT: 0xFFF63E10:loc_FFF63E10
  FFF63D93  388600            bra.w   loc_FFF63E19  ; XREF OUT: 0xFFF63E19:loc_FFF63E19
loc_FFF63D96:
  ; XREF IN: 0xFFF63D78(Code_Near_Jump)
  FFF63D96  710518            add     #24h+var_C, sp, r5
  FFF63D99  7EA5              push.l  r5
  FFF63D9B  710514            add     #28h+var_14, sp, r5
  FFF63D9E  7EA5              push.l  r5
  FFF63DA0  710514            add     #2Ch+var_18, sp, r5
  FFF63DA3  7EA5              push.l  r5
  FFF63DA5  710410            add     #30h+var_20, sp, r4
  FFF63DA8  710328            add     #30h+var_8, sp, r3
  FFF63DAB  710214            add     #30h+var_1C, sp, r2
  FFF63DAE  71012C            add     #30h+var_4, sp, r1
  FFF63DB1  397600            bsr.w   sub_FFF63E27  ; XREF OUT: 0xFFF63E27:sub_FFF63E27
  FFF63DB4  62C0              add     #0Ch, sp
  FFF63DB6  2E63              bra.b   loc_FFF63E19  ; XREF OUT: 0xFFF63E19:loc_FFF63E19
loc_FFF63DB8:
  ; XREF IN: 0xFFF63D7C(Code_Near_Jump)
  FFF63DB8  71050C            add     #24h+var_18, sp, r5
  FFF63DBB  7EA5              push.l  r5
  FFF63DBD  710414            add     #28h+var_14, sp, r4
  FFF63DC0  710308            add     #28h+var_20, sp, r3
  FFF63DC3  71020C            add     #28h+var_1C, sp, r2
  FFF63DC6  710124            add     #28h+var_4, sp, r1
  FFF63DC9  39D701            bsr.w   sub_FFF63FA0  ; XREF OUT: 0xFFF63FA0:sub_FFF63FA0
  FFF63DCC  6240              add     #4, sp
  FFF63DCE  2E4B              bra.b   loc_FFF63E19  ; XREF OUT: 0xFFF63E19:loc_FFF63E19
loc_FFF63DD0:
  ; XREF IN: 0xFFF63D80(Code_Near_Jump)
  FFF63DD0  710518            add     #24h+var_C, sp, r5
  FFF63DD3  7EA5              push.l  r5
  FFF63DD5  710510            add     #28h+var_18, sp, r5
  FFF63DD8  7EA5              push.l  r5
  FFF63DDA  710418            add     #2Ch+var_14, sp, r4
  FFF63DDD  71030C            add     #2Ch+var_20, sp, r3
  FFF63DE0  710210            add     #2Ch+var_1C, sp, r2
  FFF63DE3  710128            add     #2Ch+var_4, sp, r1
  FFF63DE6  394302            bsr.w   sub_FFF64029  ; XREF OUT: 0xFFF64029:sub_FFF64029
  FFF63DE9  2E19              bra.b   loc_FFF63E02  ; XREF OUT: 0xFFF63E02:loc_FFF63E02
loc_FFF63DEB:
  ; XREF IN: 0xFFF63D84(Code_Near_Jump)
  FFF63DEB  710510            add     #24h+var_14, sp, r5
  FFF63DEE  7EA5              push.l  r5
  FFF63DF0  710510            add     #28h+var_18, sp, r5
  FFF63DF3  7EA5              push.l  r5
  FFF63DF5  AA81              mov.l   2Ch+var_4[sp], r1
  FFF63DF7  EF62              mov.l   r6, r2
  FFF63DF9  71030C            add     #2Ch+var_20, sp, r3
  FFF63DFC  710410            add     #2Ch+var_1C, sp, r4
  FFF63DFF  398D02            bsr.w   sub_FFF6408C  ; XREF OUT: 0xFFF6408C:sub_FFF6408C
loc_FFF63E02:
  ; XREF IN: 0xFFF63DE9(Code_Near_Jump)
  FFF63E02  6280              add     #8, sp
  FFF63E04  2E15              bra.b   loc_FFF63E19  ; XREF OUT: 0xFFF63E19:loc_FFF63E19
loc_FFF63E06:
  ; XREF IN: 0xFFF63D88(Code_Near_Jump)
  FFF63E06  39F0FE            bsr.w   sub_FFF63CF6  ; XREF OUT: 0xFFF63CF6:sub_FFF63CF6
  FFF63E09  0C                bra.s   loc_FFF63E0D  ; XREF OUT: 0xFFF63E0D:loc_FFF63E0D
loc_FFF63E0A:
  ; XREF IN: 0xFFF63D8C(Code_Near_Jump)
  FFF63E0A  3960FA            bsr.w   sub_FFF6386A  ; XREF OUT: 0xFFF6386A:sub_FFF6386A
loc_FFF63E0D:
  ; XREF IN: 0xFFF63E09(Code_Near_Jump)
  FFF63E0D  8201              mov.b   r1, 24h+var_1C[sp]
  FFF63E0F  0A                bra.s   loc_FFF63E19  ; XREF OUT: 0xFFF63E19:loc_FFF63E19
loc_FFF63E10:
  ; XREF IN: 0xFFF63D90(Code_Near_Jump)
  FFF63E10  710208            add     #24h+var_1C, sp, r2
  FFF63E13  710114            add     #24h+var_10, sp, r1
  FFF63E16  39D403            bsr.w   sub_FFF641EA  ; XREF OUT: 0xFFF641EA:sub_FFF641EA
loc_FFF63E19:
  ; XREF IN: 0xFFF63D93(Code_Near_Jump), 0xFFF63DB6(Code_Near_Jump), 0xFFF63DCE(Code_Near_Jump), 0xFFF63E04(Code_Near_Jump), 0xFFF63E0F(Code_Near_Jump)
  FFF63E19  8B03              mov.b   24h+var_18[sp], r3
  FFF63E1B  710208            add     #24h+var_1C, sp, r2
  FFF63E1E  710120            add     #24h+var_4, sp, r1
  FFF63E21  394603            bsr.w   sub_FFF64167  ; XREF OUT: 0xFFF64167:sub_FFF64167
  FFF63E24  383EFF            bra.w   loc_FFF63D62  ; XREF OUT: 0xFFF63D62:loc_FFF63D62
