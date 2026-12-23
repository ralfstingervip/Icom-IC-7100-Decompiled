; ============================================================================
; Function: sub_FFF24D59
; Address:  0xFFF24D59 - 0xFFF24E4C (size=243 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24BC8 (sub_FFF24B9F) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF68850 (sub_FFF68850) [Code_Near_Call]
;   -> 0xFFF54D60 (sub_FFF54D60) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF437EF (sub_FFF437EF) [Code_Near_Call]
;   -> 0xFFF3BE02 (sub_FFF3BE02) [Code_Near_Call]
; ============================================================================

sub_FFF24D59:
  ; XREF IN: 0xFFF24BC8(Code_Near_Call)
  FFF24D59  6E67              pushm   r6-r7
  FFF24D5B  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF24D61  6606              mov.l   #0, r6
  FFF24D63  F55732            btst    #7, 32h[r5].b
  FFF24D66  3BDF00            bne.w   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24D69  F55232            btst    #2, 32h[r5].b
  FFF24D6C  3BD900            bne.w   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24D6F  05592001          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF24D73  6101              cmp     #0, r1
  FFF24D75  3BD000            bne.w   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24D78  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF24D7E  F457              btst    #7, [r5].b
  FFF24D80  1D                bne.s   loc_FFF24D85  ; XREF OUT: 0xFFF24D85:loc_FFF24D85
  FFF24D81  F456              btst    #6, [r5].b
  FFF24D83  200F              beq.b   loc_FFF24D92  ; XREF OUT: 0xFFF24D92:loc_FFF24D92
loc_FFF24D85:
  ; XREF IN: 0xFFF24D80(Code_Near_Jump)
  FFF24D85  FB42AFD50000      mov.l   #byte_D5AF, r4  ; XREF OUT: 0x0000D5AF:byte_D5AF
  FFF24D8B  5845              movu.b  [r4], r5
  FFF24D8D  6105              cmp     #0, r5
  FFF24D8F  3BB600            bne.w   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
loc_FFF24D92:
  ; XREF IN: 0xFFF24D83(Code_Near_Jump)
  FFF24D92  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF24D98  B97D              movu.w  0Ah[r7], r5
  FFF24D9A  755517            cmp     #17h, r5
  FFF24D9D  2110              bne.b   loc_FFF24DAD  ; XREF OUT: 0xFFF24DAD:loc_FFF24DAD
  FFF24D9F  FB32AC080000      mov.l   #byte_8AC, r3  ; XREF OUT: 0x000008AC:byte_8AC
  FFF24DA5  59344D            movu.b  4Dh[r3], r4
  FFF24DA8  6104              cmp     #0, r4
  FFF24DAA  3A9B00            beq.w   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
loc_FFF24DAD:
  ; XREF IN: 0xFFF24D9D(Code_Near_Jump)
  FFF24DAD  755518            cmp     #18h, r5
  FFF24DB0  1A                bne.s   loc_FFF24DBA  ; XREF OUT: 0xFFF24DBA:loc_FFF24DBA
  FFF24DB1  05149701          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF24DB5  6101              cmp     #0, r1
  FFF24DB7  3A8E00            beq.w   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
loc_FFF24DBA:
  ; XREF IN: 0xFFF24DB0(Code_Near_Jump)
  FFF24DBA  FB525EA80000      mov.l   #byte_A85E, r5  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF24DC0  F457              btst    #7, [r5].b
  FFF24DC2  16                beq.s   loc_FFF24DC8  ; XREF OUT: 0xFFF24DC8:loc_FFF24DC8
  FFF24DC3  F455              btst    #5, [r5].b
  FFF24DC5  3B8000            bne.w   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
loc_FFF24DC8:
  ; XREF IN: 0xFFF24DC2(Code_Near_Jump)
  FFF24DC8  B97D              movu.w  0Ah[r7], r5
  FFF24DCA  755512            cmp     #12h, r5
  FFF24DCD  210E              bne.b   loc_FFF24DDB  ; XREF OUT: 0xFFF24DDB:loc_FFF24DDB
  FFF24DCF  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF24DD5  B04D              movu.b  1[r4], r5
  FFF24DD7  6105              cmp     #0, r5
  FFF24DD9  216C              bne.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
loc_FFF24DDB:
  ; XREF IN: 0xFFF24DCD(Code_Near_Jump)
  FFF24DDB  05753A04          bsr.a   sub_FFF68850  ; XREF OUT: 0xFFF68850:sub_FFF68850
  FFF24DDF  6121              cmp     #2, r1
  FFF24DE1  2064              beq.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24DE3  FB52AAD50000      mov.l   #byte_D5AA, r5  ; XREF OUT: 0x0000D5AA:byte_D5AA
  FFF24DE9  F455              btst    #5, [r5].b
  FFF24DEB  215A              bne.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24DED  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF24DF3  F454              btst    #4, [r5].b
  FFF24DF5  2150              bne.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24DF7  F455              btst    #5, [r5].b
  FFF24DF9  214C              bne.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24DFB  0565FF02          bsr.a   sub_FFF54D60  ; XREF OUT: 0xFFF54D60:sub_FFF54D60
  FFF24DFF  6101              cmp     #0, r1
  FFF24E01  2144              bne.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24E03  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF24E09  F452              btst    #2, [r5].b
  FFF24E0B  213A              bne.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24E0D  F451              btst    #1, [r5].b
  FFF24E0F  2136              bne.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24E11  FB4203AF0000      mov.l   #byte_AF03, r4  ; XREF OUT: 0x0000AF03:byte_AF03
  FFF24E17  5845              movu.b  [r4], r5
  FFF24E19  6105              cmp     #0, r5
  FFF24E1B  212A              bne.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24E1D  050E5A03          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF24E21  6101              cmp     #0, r1
  FFF24E23  2122              bne.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24E25  05CAE901          bsr.a   sub_FFF437EF  ; XREF OUT: 0xFFF437EF:sub_FFF437EF
  FFF24E29  6101              cmp     #0, r1
  FFF24E2B  211A              bne.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24E2D  B979              movu.w  0Ah[r7], r1
  FFF24E2F  05D36F01          bsr.a   sub_FFF3BE02  ; XREF OUT: 0xFFF3BE02:sub_FFF3BE02
  FFF24E33  6101              cmp     #0, r1
  FFF24E35  2110              bne.b   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24E37  B97D              movu.w  0Ah[r7], r5
  FFF24E39  7555A3            cmp     #-5Dh, r5
  FFF24E3C  11                beq.s   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24E3D  7555A4            cmp     #-5Ch, r5
  FFF24E40  15                beq.s   loc_FFF24E45  ; XREF OUT: 0xFFF24E45:loc_FFF24E45
  FFF24E41  75557E            cmp     #7Eh, r5 ; '~'
  FFF24E44  1B                bne.s   loc_FFF24E47  ; XREF OUT: 0xFFF24E47:loc_FFF24E47
loc_FFF24E45:
  ; XREF IN: 0xFFF24D66(Code_Near_Jump), 0xFFF24D6C(Code_Near_Jump), 0xFFF24D75(Code_Near_Jump), 0xFFF24D8F(Code_Near_Jump), 0xFFF24DAA(Code_Near_Jump), 0xFFF24DB7(Code_Near_Jump), 0xFFF24DC5(Code_Near_Jump), 0xFFF24DD9(Code_Near_Jump), ... (+13)
  FFF24E45  6616              mov.l   #1, r6
loc_FFF24E47:
  ; XREF IN: 0xFFF24E44(Code_Near_Jump)
  FFF24E47  EF61              mov.l   r6, r1
  FFF24E49  3F6702            rtsd    #8, r6-r7
