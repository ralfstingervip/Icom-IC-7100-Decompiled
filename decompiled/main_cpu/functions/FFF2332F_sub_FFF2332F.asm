; ============================================================================
; Function: sub_FFF2332F
; Address:  0xFFF2332F - 0xFFF2338B (size=92 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF39D9B (sub_FFF39D9B) [Code_Near_Call]
;   -> 0xFFF39D98 (sub_FFF39D98) [Code_Near_Call]
;   -> 0xFFF2331B (sub_FFF2331B) [Code_Near_Call]
;   -> 0xFFF23307 (sub_FFF23307) [Code_Near_Call]
; ============================================================================

sub_FFF2332F:
  ; XREF IN: 0xFFF7F2AC(Data_Offset)
  FFF2332F  057B0202          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF23333  6101              cmp     #0, r1
  FFF23335  17                beq.s   loc_FFF2333C  ; XREF OUT: 0xFFF2333C:loc_FFF2333C
  FFF23336  05656A01          bsr.a   sub_FFF39D9B  ; XREF OUT: 0xFFF39D9B:sub_FFF39D9B
  FFF2333A  2E4C              bra.b   loc_FFF23386  ; XREF OUT: 0xFFF23386:loc_FFF23386
loc_FFF2333C:
  ; XREF IN: 0xFFF23335(Code_Near_Jump)
  FFF2333C  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF23342  5A45B105          movu.b  5B1h[r4], r5
  FFF23346  6105              cmp     #0, r5
  FFF23348  2029              beq.b   loc_FFF23371  ; XREF OUT: 0xFFF23371:loc_FFF23371
  FFF2334A  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF23350  F457              btst    #7, [r5].b
  FFF23352  211B              bne.b   loc_FFF2336D  ; XREF OUT: 0xFFF2336D:loc_FFF2336D
  FFF23354  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF2335A  F457              btst    #7, [r5].b
  FFF2335C  2111              bne.b   loc_FFF2336D  ; XREF OUT: 0xFFF2336D:loc_FFF2336D
  FFF2335E  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF23364  F457              btst    #7, [r5].b
  FFF23366  1F                bne.s   loc_FFF2336D  ; XREF OUT: 0xFFF2336D:loc_FFF2336D
  FFF23367  05316A01          bsr.a   sub_FFF39D98  ; XREF OUT: 0xFFF39D98:sub_FFF39D98
  FFF2336B  2E1B              bra.b   loc_FFF23386  ; XREF OUT: 0xFFF23386:loc_FFF23386
loc_FFF2336D:
  ; XREF IN: 0xFFF23352(Code_Near_Jump), 0xFFF2335C(Code_Near_Jump), 0xFFF23366(Code_Near_Jump)
  FFF2336D  6625              mov.l   #2, r5
  FFF2336F  2E19              bra.b   loc_FFF23388  ; XREF OUT: 0xFFF23388:loc_FFF23388
loc_FFF23371:
  ; XREF IN: 0xFFF23348(Code_Near_Jump)
  FFF23371  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF23377  F5574A            btst    #7, 4Ah[r5].b
  FFF2337A  19                bne.s   loc_FFF23383  ; XREF OUT: 0xFFF23383:loc_FFF23383
  FFF2337B  F5564A            btst    #6, 4Ah[r5].b
  FFF2337E  15                beq.s   loc_FFF23383  ; XREF OUT: 0xFFF23383:loc_FFF23383
  FFF2337F  399CFF            bsr.w   sub_FFF2331B  ; XREF OUT: 0xFFF2331B:sub_FFF2331B
  FFF23382  0C                bra.s   loc_FFF23386  ; XREF OUT: 0xFFF23386:loc_FFF23386
loc_FFF23383:
  ; XREF IN: 0xFFF2337A(Code_Near_Jump), 0xFFF2337E(Code_Near_Jump)
  FFF23383  3984FF            bsr.w   sub_FFF23307  ; XREF OUT: 0xFFF23307:sub_FFF23307
loc_FFF23386:
  ; XREF IN: 0xFFF2333A(Code_Near_Jump), 0xFFF2336B(Code_Near_Jump), 0xFFF23382(Code_Near_Jump)
  FFF23386  EF15              mov.l   r1, r5
loc_FFF23388:
  ; XREF IN: 0xFFF2336F(Code_Near_Jump)
  FFF23388  EF51              mov.l   r5, r1
  FFF2338A  02                rts
