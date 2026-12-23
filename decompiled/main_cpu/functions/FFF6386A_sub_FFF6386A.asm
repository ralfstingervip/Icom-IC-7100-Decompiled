; ============================================================================
; Function: sub_FFF6386A
; Address:  0xFFF6386A - 0xFFF639A5 (size=315 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63E0A (sub_FFF63D4F) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF631D0 (sub_FFF631D0) [Code_Near_Call]
;   -> 0xFFF632BA (sub_FFF632BA) [Code_Near_Call]
;   -> 0xFFF63319 (sub_FFF63319) [Code_Near_Call]
;   -> 0xFFF65F84 (sub_FFF65F84) [Code_Near_Call]
;   -> 0xFFF633C6 (sub_FFF633C6) [Code_Near_Call]
;   -> 0xFFF63429 (sub_FFF63429) [Code_Near_Call]
;   -> 0xFFF634B1 (sub_FFF634B1) [Code_Near_Call]
;   -> 0xFFF63559 (sub_FFF63559) [Code_Near_Call]
;   -> 0xFFF6357E (sub_FFF6357E) [Code_Near_Call]
;   -> 0xFFF636E1 (sub_FFF636E1) [Code_Near_Call]
;   -> 0xFFF68BD5 (sub_FFF68BD5) [Code_Near_Call]
; ============================================================================

sub_FFF6386A:
  ; XREF IN: 0xFFF63E0A(Code_Near_Call)
  FFF6386A  6E6A              pushm   r6-r10
  FFF6386C  71009C            add     #-64h, sp, sp
  FFF6386F  FBA288180100      mov.l   #byte_11888, r10  ; XREF OUT: 0x00011888:byte_11888
  FFF63875  58A5              movu.b  [r10], r5
  FFF63877  6606              mov.l   #0, r6
  FFF63879  8606              mov.b   r6, 64h+var_4C[sp]
  FFF6387B  6145              cmp     #4, r5
  FFF6387D  3ADB00            beq.w   loc_FFF63958  ; XREF OUT: 0xFFF63958:loc_FFF63958
  FFF63880  6175              cmp     #7, r5
  FFF63882  3AD600            beq.w   loc_FFF63958  ; XREF OUT: 0xFFF63958:loc_FFF63958
  FFF63885  6185              cmp     #8, r5
  FFF63887  3AD100            beq.w   loc_FFF63958  ; XREF OUT: 0xFFF63958:loc_FFF63958
  FFF6388A  6195              cmp     #9, r5
  FFF6388C  3ACC00            beq.w   loc_FFF63958  ; XREF OUT: 0xFFF63958:loc_FFF63958
  FFF6388F  710404            add     #64h+var_60, sp, r4
  FFF63892  710218            add     #64h+var_4C, sp, r2
  FFF63895  6601              mov.l   #0, r1
  FFF63897  EF03              mov.l   sp, r3
  FFF63899  3937F9            bsr.w   sub_FFF631D0  ; XREF OUT: 0xFFF631D0:sub_FFF631D0
  FFF6389C  58A5              movu.b  [r10], r5
  FFF6389E  EF09              mov.l   sp, r9
  FFF638A0  6125              cmp     #2, r5
  FFF638A2  203F              beq.b   loc_FFF638E1  ; XREF OUT: 0xFFF638E1:loc_FFF638E1
  FFF638A4  B605              movu.b  64h+var_4C[sp], r5
  FFF638A6  6105              cmp     #0, r5
  FFF638A8  2039              beq.b   loc_FFF638E1  ; XREF OUT: 0xFFF638E1:loc_FFF638E1
  FFF638AA  71081C            add     #64h+var_48, sp, r8
  FFF638AD  710720            add     #64h+var_44, sp, r7
  FFF638B0  6601              mov.l   #0, r1
  FFF638B2  EF82              mov.l   r8, r2
  FFF638B4  EF73              mov.l   r7, r3
  FFF638B6  3904FA            bsr.w   sub_FFF632BA  ; XREF OUT: 0xFFF632BA:sub_FFF632BA
  FFF638B9  EF16              mov.l   r1, r6
  FFF638BB  7501FB            cmp     #-5, r1
  FFF638BE  3A9800            beq.w   loc_FFF63956  ; XREF OUT: 0xFFF63956:loc_FFF63956
  FFF638C1  6106              cmp     #0, r6
  FFF638C3  3B9500            bne.w   loc_FFF63958  ; XREF OUT: 0xFFF63958:loc_FFF63958
  FFF638C6  6601              mov.l   #0, r1
  FFF638C8  EF82              mov.l   r8, r2
  FFF638CA  EF73              mov.l   r7, r3
  FFF638CC  394DFA            bsr.w   sub_FFF63319  ; XREF OUT: 0xFFF63319:sub_FFF63319
  FFF638CF  FBF2A8160100      mov.l   #byte_116A8, r15  ; XREF OUT: 0x000116A8:byte_116A8
  FFF638D5  58F5              movu.b  [r15], r5
  FFF638D7  EF16              mov.l   r1, r6
  FFF638D9  6115              cmp     #1, r5
  FFF638DB  207B              beq.b   loc_FFF63956  ; XREF OUT: 0xFFF63956:loc_FFF63956
  FFF638DD  6106              cmp     #0, r6
  FFF638DF  2179              bne.b   loc_FFF63958  ; XREF OUT: 0xFFF63958:loc_FFF63958
loc_FFF638E1:
  ; XREF IN: 0xFFF638A2(Code_Near_Jump), 0xFFF638A8(Code_Near_Jump)
  FFF638E1  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF638E7  5845              movu.b  [r4], r5
  FFF638E9  6105              cmp     #0, r5
  FFF638EB  11                beq.s   loc_FFF638F4  ; XREF OUT: 0xFFF638F4:loc_FFF638F4
  FFF638EC  05982600          bsr.a   sub_FFF65F84  ; XREF OUT: 0xFFF65F84:sub_FFF65F84
  FFF638F0  6101              cmp     #0, r1
  FFF638F2  2066              beq.b   loc_FFF63958  ; XREF OUT: 0xFFF63958:loc_FFF63958
loc_FFF638F4:
  ; XREF IN: 0xFFF638EB(Code_Near_Jump)
  FFF638F4  FBF2A8160100      mov.l   #byte_116A8, r15  ; XREF OUT: 0x000116A8:byte_116A8
  FFF638FA  58F5              movu.b  [r15], r5
  FFF638FC  6115              cmp     #1, r5
  FFF638FE  2058              beq.b   loc_FFF63956  ; XREF OUT: 0xFFF63956:loc_FFF63956
  FFF63900  710404            add     #64h+var_60, sp, r4
  FFF63903  710324            add     #64h+var_40, sp, r3
  FFF63906  6601              mov.l   #0, r1
  FFF63908  EF92              mov.l   r9, r2
  FFF6390A  39BCFA            bsr.w   sub_FFF633C6  ; XREF OUT: 0xFFF633C6:sub_FFF633C6
  FFF6390D  B605              movu.b  64h+var_4C[sp], r5
  FFF6390F  6105              cmp     #0, r5
  FFF63911  203F              beq.b   loc_FFF63950  ; XREF OUT: 0xFFF63950:loc_FFF63950
  FFF63913  71081C            add     #64h+var_48, sp, r8
  FFF63916  710720            add     #64h+var_44, sp, r7
  FFF63919  710224            add     #64h+var_40, sp, r2
  FFF6391C  6601              mov.l   #0, r1
  FFF6391E  EF83              mov.l   r8, r3
  FFF63920  EF74              mov.l   r7, r4
  FFF63922  3907FB            bsr.w   sub_FFF63429  ; XREF OUT: 0xFFF63429:sub_FFF63429
  FFF63925  EF16              mov.l   r1, r6
  FFF63927  7501FB            cmp     #-5, r1
  FFF6392A  202C              beq.b   loc_FFF63956  ; XREF OUT: 0xFFF63956:loc_FFF63956
  FFF6392C  6106              cmp     #0, r6
  FFF6392E  212A              bne.b   loc_FFF63958  ; XREF OUT: 0xFFF63958:loc_FFF63958
  FFF63930  710504            add     #64h+var_60, sp, r5
  FFF63933  7EA5              push.l  r5
  FFF63935  6601              mov.l   #0, r1
  FFF63937  EF94              mov.l   r9, r4
  FFF63939  EF82              mov.l   r8, r2
  FFF6393B  EF73              mov.l   r7, r3
  FFF6393D  3974FB            bsr.w   sub_FFF634B1  ; XREF OUT: 0xFFF634B1:sub_FFF634B1
  FFF63940  6240              add     #4, sp
  FFF63942  FBF2A8160100      mov.l   #byte_116A8, r15  ; XREF OUT: 0x000116A8:byte_116A8
  FFF63948  58F5              movu.b  [r15], r5
  FFF6394A  EF16              mov.l   r1, r6
  FFF6394C  6115              cmp     #1, r5
  FFF6394E  10                beq.s   loc_FFF63956  ; XREF OUT: 0xFFF63956:loc_FFF63956
  FFF6394F  09                bra.s   loc_FFF63958  ; XREF OUT: 0xFFF63958:loc_FFF63958
loc_FFF63950:
  ; XREF IN: 0xFFF63911(Code_Near_Jump)
  FFF63950  6601              mov.l   #0, r1
  FFF63952  3907FC            bsr.w   sub_FFF63559  ; XREF OUT: 0xFFF63559:sub_FFF63559
  FFF63955  0B                bra.s   loc_FFF63958  ; XREF OUT: 0xFFF63958:loc_FFF63958
loc_FFF63956:
  ; XREF IN: 0xFFF638BE(Code_Near_Jump), 0xFFF638DB(Code_Near_Jump), 0xFFF638FE(Code_Near_Jump), 0xFFF6392A(Code_Near_Jump), 0xFFF6394E(Code_Near_Jump)
  FFF63956  6606              mov.l   #0, r6
loc_FFF63958:
  ; XREF IN: 0xFFF6387D(Code_Near_Jump), 0xFFF63882(Code_Near_Jump), 0xFFF63887(Code_Near_Jump), 0xFFF6388C(Code_Near_Jump), 0xFFF638C3(Code_Near_Jump), 0xFFF638DF(Code_Near_Jump), 0xFFF638F2(Code_Near_Jump), 0xFFF6392E(Code_Near_Jump), ... (+2)
  FFF63958  58A5              movu.b  [r10], r5
  FFF6395A  3C8800            mov.b   #0, 64h+var_4C[sp]
  FFF6395D  6135              cmp     #3, r5
  FFF6395F  14                beq.s   loc_FFF63963  ; XREF OUT: 0xFFF63963:loc_FFF63963
  FFF63960  6175              cmp     #7, r5
  FFF63962  18                bne.s   loc_FFF6396A  ; XREF OUT: 0xFFF6396A:loc_FFF6396A
loc_FFF63963:
  ; XREF IN: 0xFFF6395F(Code_Near_Jump)
  FFF63963  6601              mov.l   #0, r1
  FFF63965  3919FC            bsr.w   sub_FFF6357E  ; XREF OUT: 0xFFF6357E:sub_FFF6357E
  FFF63968  58A5              movu.b  [r10], r5
loc_FFF6396A:
  ; XREF IN: 0xFFF63962(Code_Near_Jump)
  FFF6396A  6135              cmp     #3, r5
  FFF6396C  14                beq.s   loc_FFF63970  ; XREF OUT: 0xFFF63970:loc_FFF63970
  FFF6396D  6185              cmp     #8, r5
  FFF6396F  18                bne.s   loc_FFF63977  ; XREF OUT: 0xFFF63977:loc_FFF63977
loc_FFF63970:
  ; XREF IN: 0xFFF6396C(Code_Near_Jump)
  FFF63970  6611              mov.l   #1, r1
  FFF63972  390CFC            bsr.w   sub_FFF6357E  ; XREF OUT: 0xFFF6357E:sub_FFF6357E
  FFF63975  58A5              movu.b  [r10], r5
loc_FFF63977:
  ; XREF IN: 0xFFF6396F(Code_Near_Jump)
  FFF63977  6135              cmp     #3, r5
  FFF63979  14                beq.s   loc_FFF6397D  ; XREF OUT: 0xFFF6397D:loc_FFF6397D
  FFF6397A  6195              cmp     #9, r5
  FFF6397C  18                bne.s   loc_FFF63984  ; XREF OUT: 0xFFF63984:loc_FFF63984
loc_FFF6397D:
  ; XREF IN: 0xFFF63979(Code_Near_Jump)
  FFF6397D  6621              mov.l   #2, r1
  FFF6397F  39FFFB            bsr.w   sub_FFF6357E  ; XREF OUT: 0xFFF6357E:sub_FFF6357E
  FFF63982  58A5              movu.b  [r10], r5
loc_FFF63984:
  ; XREF IN: 0xFFF6397C(Code_Near_Jump)
  FFF63984  6135              cmp     #3, r5
  FFF63986  2111              bne.b   loc_FFF63997  ; XREF OUT: 0xFFF63997:loc_FFF63997
  FFF63988  710220            add     #64h+var_44, sp, r2
  FFF6398B  71011C            add     #64h+var_48, sp, r1
  FFF6398E  3953FD            bsr.w   sub_FFF636E1  ; XREF OUT: 0xFFF636E1:sub_FFF636E1
  FFF63991  EF16              mov.l   r1, r6
  FFF63993  05425200          bsr.a   sub_FFF68BD5  ; XREF OUT: 0xFFF68BD5:sub_FFF68BD5
loc_FFF63997:
  ; XREF IN: 0xFFF63986(Code_Near_Jump)
  FFF63997  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF6399D  F84400            mov.b   #0, [r4]
  FFF639A0  EF61              mov.l   r6, r1
  FFF639A2  3F6A1E            rtsd    #78h, r6-r10
