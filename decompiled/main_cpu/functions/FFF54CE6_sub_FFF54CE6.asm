; ============================================================================
; Function: sub_FFF54CE6
; Address:  0xFFF54CE6 - 0xFFF54D1B (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF54BF0 (sub_FFF54BD1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF489B9 (sub_FFF489B9) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF54CE6:
  ; XREF IN: 0xFFF54BF0(Code_Near_Call)
  FFF54CE6  6E67              pushm   r6-r7
  FFF54CE8  EF17              mov.l   r1, r7
  FFF54CEA  05CF3CFF          bsr.a   sub_FFF489B9  ; XREF OUT: 0xFFF489B9:sub_FFF489B9
  FFF54CEE  EF16              mov.l   r1, r6
  FFF54CF0  050710FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF54CF4  5B77              movu.b  r7, r7
  FFF54CF6  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54CFC  EF54              mov.l   r5, r4
  FFF54CFE  6107              cmp     #0, r7
  FFF54D00  11                beq.s   loc_FFF54D09  ; XREF OUT: 0xFFF54D09:loc_FFF54D09
  FFF54D01  F451              btst    #1, [r5].b
  FFF54D03  FCDB52            scgeu.l r5
  FFF54D06  EF56              mov.l   r5, r6
  FFF54D08  08                bra.s   loc_FFF54D10  ; XREF OUT: 0xFFF54D10:loc_FFF54D10
loc_FFF54D09:
  ; XREF IN: 0xFFF54D00(Code_Near_Jump)
  FFF54D09  F451              btst    #1, [r5].b
  FFF54D0B  FCDB52            scgeu.l r5
  FFF54D0E  5756              or      r5, r6
loc_FFF54D10:
  ; XREF IN: 0xFFF54D08(Code_Near_Jump)
  FFF54D10  F049              bclr    #1, [r4].b
  FFF54D12  050210FE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF54D16  5B61              movu.b  r6, r1
  FFF54D18  3F6702            rtsd    #8, r6-r7
