; ============================================================================
; Function: sub_FFF0E82C
; Address:  0xFFF0E82C - 0xFFF0E98A (size=350 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0E790 (sub_FFF0E75E) [Code_Near_Call]
;   <- 0xFFF0E9D2 (sub_FFF0E9BD) [Code_Near_Call]
;   <- 0xFFF0EDAA (sub_FFF0EC95) [Code_Near_Call]
;   <- 0xFFF0EDB5 (sub_FFF0EC95) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0EF02 (sub_FFF0EF02) [Code_Near_Call]
; ============================================================================

sub_FFF0E82C:
  ; XREF IN: 0xFFF0E790(Code_Near_Call), 0xFFF0E9D2(Code_Near_Call), 0xFFF0EDAA(Code_Near_Call), 0xFFF0EDB5(Code_Near_Call)
  FFF0E82C  6E6B              pushm   r6-r11
  FFF0E82E  6040              sub     #4, sp
  FFF0E830  FB52DA8C0000      mov.l   #byte_8CDA, r5  ; XREF OUT: 0x00008CDA:byte_8CDA
  FFF0E836  EF1A              mov.l   r1, r10
  FFF0E838  F456              btst    #6, [r5].b
  FFF0E83A  3B4D01            bne.w   loc_FFF0E987  ; XREF OUT: 0xFFF0E987:loc_FFF0E987
  FFF0E83D  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0E843  5A345201          movu.b  152h[r3], r4
  FFF0E847  5B28              movu.b  r2, r8
  FFF0E849  6104              cmp     #0, r4
  FFF0E84B  211B              bne.b   loc_FFF0E866  ; XREF OUT: 0xFFF0E866:loc_FFF0E866
  FFF0E84D  61D8              cmp     #0Dh, r8
  FFF0E84F  1D                bne.s   loc_FFF0E854  ; XREF OUT: 0xFFF0E854:loc_FFF0E854
  FFF0E850  66A8              mov.l   #0Ah, r8
  FFF0E852  2E1A              bra.b   loc_FFF0E86C  ; XREF OUT: 0xFFF0E86C:loc_FFF0E86C
loc_FFF0E854:
  ; XREF IN: 0xFFF0E84F(Code_Near_Jump)
  FFF0E854  61A8              cmp     #0Ah, r8
  FFF0E856  2132              bne.b   loc_FFF0E888  ; XREF OUT: 0xFFF0E888:loc_FFF0E888
  FFF0E858  FB42DE8C0000      mov.l   #byte_8CDE, r4  ; XREF OUT: 0x00008CDE:byte_8CDE
  FFF0E85E  5845              movu.b  [r4], r5
  FFF0E860  6105              cmp     #0, r5
  FFF0E862  2124              bne.b   loc_FFF0E886  ; XREF OUT: 0xFFF0E886:loc_FFF0E886
  FFF0E864  2E24              bra.b   loc_FFF0E888  ; XREF OUT: 0xFFF0E888:loc_FFF0E888
loc_FFF0E866:
  ; XREF IN: 0xFFF0E84B(Code_Near_Jump)
  FFF0E866  61D8              cmp     #0Dh, r8
  FFF0E868  210F              bne.b   loc_FFF0E877  ; XREF OUT: 0xFFF0E877:loc_FFF0E877
  FFF0E86A  6608              mov.l   #0, r8
loc_FFF0E86C:
  ; XREF IN: 0xFFF0E852(Code_Near_Jump)
  FFF0E86C  FB42DE8C0000      mov.l   #byte_8CDE, r4  ; XREF OUT: 0x00008CDE:byte_8CDE
  FFF0E872  F84401            mov.b   #1, [r4]
  FFF0E875  2E1C              bra.b   loc_FFF0E891  ; XREF OUT: 0xFFF0E891:loc_FFF0E891
loc_FFF0E877:
  ; XREF IN: 0xFFF0E868(Code_Near_Jump)
  FFF0E877  61A8              cmp     #0Ah, r8
  FFF0E879  210F              bne.b   loc_FFF0E888  ; XREF OUT: 0xFFF0E888:loc_FFF0E888
  FFF0E87B  FB42DE8C0000      mov.l   #byte_8CDE, r4  ; XREF OUT: 0x00008CDE:byte_8CDE
  FFF0E881  5845              movu.b  [r4], r5
  FFF0E883  6105              cmp     #0, r5
  FFF0E885  1B                bne.s   loc_FFF0E888  ; XREF OUT: 0xFFF0E888:loc_FFF0E888
loc_FFF0E886:
  ; XREF IN: 0xFFF0E862(Code_Near_Jump)
  FFF0E886  6608              mov.l   #0, r8
loc_FFF0E888:
  ; XREF IN: 0xFFF0E856(Code_Near_Jump), 0xFFF0E864(Code_Near_Jump), 0xFFF0E879(Code_Near_Jump), 0xFFF0E885(Code_Near_Jump)
  FFF0E888  FB42DE8C0000      mov.l   #byte_8CDE, r4  ; XREF OUT: 0x00008CDE:byte_8CDE
  FFF0E88E  F84400            mov.b   #0, [r4]
loc_FFF0E891:
  ; XREF IN: 0xFFF0E875(Code_Near_Jump)
  FFF0E891  6108              cmp     #0, r8
  FFF0E893  3AF400            beq.w   loc_FFF0E987  ; XREF OUT: 0xFFF0E987:loc_FFF0E987
  FFF0E896  FBF20E8D0000      mov.l   #byte_8D0E, r15  ; XREF OUT: 0x00008D0E:byte_8D0E
  FFF0E89C  58F4              movu.b  [r15], r4
  FFF0E89E  FB92DB8C0000      mov.l   #byte_8CDB, r9  ; XREF OUT: 0x00008CDB:byte_8CDB
  FFF0E8A4  FBB2DC8C0000      mov.l   #byte_8CDC, r11  ; XREF OUT: 0x00008CDC:byte_8CDC
  FFF0E8AA  5896              movu.b  [r9], r6
  FFF0E8AC  58B7              movu.b  [r11], r7
  FFF0E8AE  6104              cmp     #0, r4
  FFF0E8B0  211A              bne.b   loc_FFF0E8CA  ; XREF OUT: 0xFFF0E8CA:loc_FFF0E8CA
  FFF0E8B2  61A8              cmp     #0Ah, r8
  FFF0E8B4  2116              bne.b   loc_FFF0E8CA  ; XREF OUT: 0xFFF0E8CA:loc_FFF0E8CA
  FFF0E8B6  FB420F8D0000      mov.l   #byte_8D0F, r4  ; XREF OUT: 0x00008D0F:byte_8D0F
  FFF0E8BC  5845              movu.b  [r4], r5
  FFF0E8BE  6105              cmp     #0, r5
  FFF0E8C0  214F              bne.b   loc_FFF0E90F  ; XREF OUT: 0xFFF0E90F:loc_FFF0E90F
  FFF0E8C2  754616            mov.l   #16h, r6
  FFF0E8C5  F84401            mov.b   #1, [r4]
  FFF0E8C8  2E47              bra.b   loc_FFF0E90F  ; XREF OUT: 0xFFF0E90F:loc_FFF0E90F
loc_FFF0E8CA:
  ; XREF IN: 0xFFF0E8B0(Code_Near_Jump), 0xFFF0E8B4(Code_Near_Jump)
  FFF0E8CA  755616            cmp     #16h, r6
  FFF0E8CD  280A              bge.b   loc_FFF0E8D7  ; XREF OUT: 0xFFF0E8D7:loc_FFF0E8D7
  FFF0E8CF  6104              cmp     #0, r4
  FFF0E8D1  203E              beq.b   loc_FFF0E90F  ; XREF OUT: 0xFFF0E90F:loc_FFF0E90F
  FFF0E8D3  6106              cmp     #0, r6
  FFF0E8D5  203A              beq.b   loc_FFF0E90F  ; XREF OUT: 0xFFF0E90F:loc_FFF0E90F
loc_FFF0E8D7:
  ; XREF IN: 0xFFF0E8CD(Code_Near_Jump)
  FFF0E8D7  6217              add     #1, r7
  FFF0E8D9  5B77              movu.b  r7, r7
  FFF0E8DB  6606              mov.l   #0, r6
  FFF0E8DD  6187              cmp     #8, r7
  FFF0E8DF  290F              blt.b   loc_FFF0E8EE  ; XREF OUT: 0xFFF0E8EE:loc_FFF0E8EE
  FFF0E8E1  FB42DD8C0000      mov.l   #byte_8CDD, r4  ; XREF OUT: 0x00008CDD:byte_8CDD
  FFF0E8E7  F84401            mov.b   #1, [r4]
  FFF0E8EA  6607              mov.l   #0, r7
  FFF0E8EC  2E0E              bra.b   loc_FFF0E8FA  ; XREF OUT: 0xFFF0E8FA:loc_FFF0E8FA
loc_FFF0E8EE:
  ; XREF IN: 0xFFF0E8DF(Code_Near_Jump)
  FFF0E8EE  FB42DD8C0000      mov.l   #byte_8CDD, r4  ; XREF OUT: 0x00008CDD:byte_8CDD
  FFF0E8F4  5845              movu.b  [r4], r5
  FFF0E8F6  6105              cmp     #0, r5
  FFF0E8F8  2017              beq.b   loc_FFF0E90F  ; XREF OUT: 0xFFF0E90F:loc_FFF0E90F
loc_FFF0E8FA:
  ; XREF IN: 0xFFF0E8EC(Code_Near_Jump)
  FFF0E8FA  EF75              mov.l   r7, r5
  FFF0E8FC  FB12298C0000      mov.l   #byte_8C29, r1  ; XREF OUT: 0x00008C29:byte_8C29
  FFF0E902  751516            mul     #16h, r5
  FFF0E905  4B51              add     r5, r1
  FFF0E907  754316            mov.l   #16h, r3
  FFF0E90A  754220            mov.l   #20h, r2 ; ' '
  FFF0E90D  7F88              sstr.b
loc_FFF0E90F:
  ; XREF IN: 0xFFF0E8C0(Code_Near_Jump), 0xFFF0E8C8(Code_Near_Jump), 0xFFF0E8D1(Code_Near_Jump), 0xFFF0E8D5(Code_Near_Jump), 0xFFF0E8F8(Code_Near_Jump)
  FFF0E90F  FBF20E8D0000      mov.l   #byte_8D0E, r15  ; XREF OUT: 0x00008D0E:byte_8D0E
  FFF0E915  58F5              movu.b  [r15], r5
  FFF0E917  6105              cmp     #0, r5
  FFF0E919  203A              beq.b   loc_FFF0E953  ; XREF OUT: 0xFFF0E953:loc_FFF0E953
  FFF0E91B  FB52E4DDF9FF      mov.l   #aRt_1, r5; "RT"  ; XREF OUT: 0xFFF9DDE4:aRt_1
  FFF0E921  D050              mov.w   [r5], 4+var_4[sp]
  FFF0E923  EF74              mov.l   r7, r4
  FFF0E925  751416            mul     #16h, r4
  FFF0E928  FB22298C0000      mov.l   #byte_8C29, r2  ; XREF OUT: 0x00008C29:byte_8C29
  FFF0E92E  FF2546            add     r4, r6, r5
  FFF0E931  7543FF            mov.l   #-1, r3
  FFF0E934  6216              add     #1, r6
  FFF0E936  5BAA              movu.b  r10, r10
  FFF0E938  FE0523            mov.b   r3, [r5, r2]
  FFF0E93B  5B66              movu.b  r6, r6
  FFF0E93D  FECA05            movu.b  [r10, sp], r5
  FFF0E940  4B64              add     r6, r4
  FFF0E942  FE0425            mov.b   r5, [r4, r2]
  FFF0E945  6216              add     #1, r6
  FFF0E947  FB420F8D0000      mov.l   #byte_8D0F, r4  ; XREF OUT: 0x00008D0F:byte_8D0F
  FFF0E94D  F84401            mov.b   #1, [r4]
  FFF0E950  F8F400            mov.b   #0, [r15]
loc_FFF0E953:
  ; XREF IN: 0xFFF0E919(Code_Near_Jump)
  FFF0E953  61A8              cmp     #0Ah, r8
  FFF0E955  201F              beq.b   loc_FFF0E974  ; XREF OUT: 0xFFF0E974:loc_FFF0E974
  FFF0E957  EF75              mov.l   r7, r5
  FFF0E959  5B66              movu.b  r6, r6
  FFF0E95B  751516            mul     #16h, r5
  FFF0E95E  FB42298C0000      mov.l   #byte_8C29, r4  ; XREF OUT: 0x00008C29:byte_8C29
  FFF0E964  4B65              add     r6, r5
  FFF0E966  FE0548            mov.b   r8, [r5, r4]
  FFF0E969  6216              add     #1, r6
  FFF0E96B  FB420F8D0000      mov.l   #byte_8D0F, r4  ; XREF OUT: 0x00008D0F:byte_8D0F
  FFF0E971  F84400            mov.b   #0, [r4]
loc_FFF0E974:
  ; XREF IN: 0xFFF0E955(Code_Near_Jump)
  FFF0E974  C396              mov.b   r6, [r9]
  FFF0E976  C3B7              mov.b   r7, [r11]
  FFF0E978  398A05            bsr.w   sub_FFF0EF02  ; XREF OUT: 0xFFF0EF02:sub_FFF0EF02
  FFF0E97B  755112            cmp     #12h, r1
  FFF0E97E  19                bne.s   loc_FFF0E987  ; XREF OUT: 0xFFF0E987:loc_FFF0E987
  FFF0E97F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0E985  F054              bset    #4, [r5].b
loc_FFF0E987:
  ; XREF IN: 0xFFF0E83A(Code_Near_Jump), 0xFFF0E893(Code_Near_Jump), 0xFFF0E97E(Code_Near_Jump)
  FFF0E987  3F6B07            rtsd    #1Ch, r6-r11
