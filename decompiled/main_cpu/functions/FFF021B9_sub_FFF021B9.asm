; ============================================================================
; Function: sub_FFF021B9
; Address:  0xFFF021B9 - 0xFFF0224B (size=146 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF175FF (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF021B9:
  ; XREF IN: 0xFFF175FF(Code_Near_Call)
  FFF021B9  6E25              pushm   r2-r5
  FFF021BB  FB4E30C008        mov.l   #byte_8C030, r4  ; XREF OUT: 0x0008C030:byte_8C030
  FFF021C0  5845              movu.b  [r4], r5
  FFF021C2  FB2E10C008        mov.l   #byte_8C010, r2  ; XREF OUT: 0x0008C010:byte_8C010
  FFF021C7  5823              movu.b  [r2], r3
  FFF021C9  7A75              bclr    #7, r5
  FFF021CB  C345              mov.b   r5, [r4]
  FFF021CD  7873              bset    #7, r3
  FFF021CF  C323              mov.b   r3, [r2]
  FFF021D1  03                nop
  FFF021D2  03                nop
  FFF021D3  03                nop
  FFF021D4  03                nop
  FFF021D5  03                nop
  FFF021D6  03                nop
  FFF021D7  03                nop
  FFF021D8  03                nop
  FFF021D9  03                nop
  FFF021DA  03                nop
  FFF021DB  03                nop
  FFF021DC  03                nop
  FFF021DD  03                nop
  FFF021DE  03                nop
  FFF021DF  03                nop
  FFF021E0  03                nop
  FFF021E1  03                nop
  FFF021E2  03                nop
  FFF021E3  03                nop
  FFF021E4  03                nop
  FFF021E5  03                nop
  FFF021E6  03                nop
  FFF021E7  03                nop
  FFF021E8  03                nop
  FFF021E9  03                nop
  FFF021EA  03                nop
  FFF021EB  03                nop
  FFF021EC  03                nop
  FFF021ED  03                nop
  FFF021EE  03                nop
  FFF021EF  03                nop
  FFF021F0  03                nop
  FFF021F1  03                nop
  FFF021F2  03                nop
  FFF021F3  03                nop
  FFF021F4  03                nop
  FFF021F5  03                nop
  FFF021F6  03                nop
  FFF021F7  03                nop
  FFF021F8  03                nop
  FFF021F9  03                nop
  FFF021FA  03                nop
  FFF021FB  03                nop
  FFF021FC  03                nop
  FFF021FD  03                nop
  FFF021FE  03                nop
  FFF021FF  03                nop
  FFF02200  03                nop
  FFF02201  03                nop
  FFF02202  03                nop
  FFF02203  03                nop
  FFF02204  03                nop
  FFF02205  03                nop
  FFF02206  03                nop
  FFF02207  03                nop
  FFF02208  7865              bset    #6, r5
  FFF0220A  C345              mov.b   r5, [r4]
  FFF0220C  03                nop
  FFF0220D  03                nop
  FFF0220E  03                nop
  FFF0220F  03                nop
  FFF02210  03                nop
  FFF02211  03                nop
  FFF02212  03                nop
  FFF02213  03                nop
  FFF02214  03                nop
  FFF02215  03                nop
  FFF02216  03                nop
  FFF02217  03                nop
  FFF02218  03                nop
  FFF02219  03                nop
  FFF0221A  03                nop
  FFF0221B  03                nop
  FFF0221C  03                nop
  FFF0221D  03                nop
  FFF0221E  03                nop
  FFF0221F  03                nop
  FFF02220  03                nop
  FFF02221  03                nop
  FFF02222  03                nop
  FFF02223  03                nop
  FFF02224  03                nop
  FFF02225  03                nop
  FFF02226  03                nop
  FFF02227  03                nop
  FFF02228  03                nop
  FFF02229  03                nop
  FFF0222A  03                nop
  FFF0222B  03                nop
  FFF0222C  03                nop
  FFF0222D  03                nop
  FFF0222E  03                nop
  FFF0222F  03                nop
  FFF02230  03                nop
  FFF02231  03                nop
  FFF02232  03                nop
  FFF02233  03                nop
  FFF02234  03                nop
  FFF02235  03                nop
  FFF02236  03                nop
  FFF02237  03                nop
  FFF02238  03                nop
  FFF02239  03                nop
  FFF0223A  03                nop
  FFF0223B  03                nop
  FFF0223C  03                nop
  FFF0223D  03                nop
  FFF0223E  03                nop
  FFF0223F  03                nop
  FFF02240  7A65              bclr    #6, r5
  FFF02242  C345              mov.b   r5, [r4]
  FFF02244  7A73              bclr    #7, r3
  FFF02246  C323              mov.b   r3, [r2]
  FFF02248  6F25              popm    r2-r5
  FFF0224A  02                rts
