; ============================================================================
; Function: sub_FFF77CE9
; Address:  0xFFF77CE9 - 0xFFF77D12 (size=41 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF730E2 (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF73476 (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF786C1 (sub_FFF78653) [Code_Near_Call]
;   <- 0xFFF786E0 (sub_FFF78653) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF77C4C (sub_FFF77C4C) [Code_Near_Call]
; ============================================================================

sub_FFF77CE9:
  ; XREF IN: 0xFFF730E2(Code_Near_Call), 0xFFF73476(Code_Near_Call), 0xFFF786C1(Code_Near_Call), 0xFFF786E0(Code_Near_Call)
  FFF77CE9  6E68              pushm   r6-r8
  FFF77CEB  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF77CF1  EC46              mov.l   [r4], r6
  FFF77CF3  EF27              mov.l   r2, r7
  FFF77CF5  EF18              mov.l   r1, r8
  FFF77CF7  716124            add     #24h, r6, r1 ; '$'
  FFF77CFA  EF82              mov.l   r8, r2
  FFF77CFC  EF73              mov.l   r7, r3
  FFF77CFE  394EFF            bsr.w   sub_FFF77C4C  ; XREF OUT: 0xFFF77C4C:sub_FFF77C4C
  FFF77D01  6101              cmp     #0, r1
  FFF77D03  210C              bne.b   loc_FFF77D0F  ; XREF OUT: 0xFFF77D0F:loc_FFF77D0F
  FFF77D05  71611C            add     #1Ch, r6, r1
  FFF77D08  EF82              mov.l   r8, r2
  FFF77D0A  EF73              mov.l   r7, r3
  FFF77D0C  3940FF            bsr.w   sub_FFF77C4C  ; XREF OUT: 0xFFF77C4C:sub_FFF77C4C
loc_FFF77D0F:
  ; XREF IN: 0xFFF77D03(Code_Near_Jump)
  FFF77D0F  3F6803            rtsd    #0Ch, r6-r8
