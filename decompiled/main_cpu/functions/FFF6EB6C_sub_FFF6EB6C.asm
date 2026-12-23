; ============================================================================
; Function: sub_FFF6EB6C
; Address:  0xFFF6EB6C - 0xFFF6EBB6 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F0A4 (sub_FFF6EF1D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF6EB6C:
  ; XREF IN: 0xFFF6F0A4(Code_Near_Call)
  FFF6EB6C  6E6A              pushm   r6-r10
  FFF6EB6E  EF1A              mov.l   r1, r10
  FFF6EB70  EF29              mov.l   r2, r9
  FFF6EB72  EF37              mov.l   r3, r7
  FFF6EB74  EF48              mov.l   r4, r8
  FFF6EB76  058171FC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6EB7A  FB427A270100      mov.l   #byte_1277A, r4  ; XREF OUT: 0x0001277A:byte_1277A
  FFF6EB80  CC45              mov.b   [r4], r5
  FFF6EB82  6616              mov.l   #1, r6
  FFF6EB84  6105              cmp     #0, r5
  FFF6EB86  2127              bne.b   loc_FFF6EBAD  ; XREF OUT: 0xFFF6EBAD:loc_FFF6EBAD
  FFF6EB88  F84401            mov.b   #1, [r4]
  FFF6EB8B  FB4281270100      mov.l   #byte_12781, r4  ; XREF OUT: 0x00012781:byte_12781
  FFF6EB91  C347              mov.b   r7, [r4]
  FFF6EB93  FB4282270100      mov.l   #byte_12782, r4  ; XREF OUT: 0x00012782:byte_12782
  FFF6EB99  C348              mov.b   r8, [r4]
  FFF6EB9B  FB42DE880000      mov.l   #byte_88DE, r4  ; XREF OUT: 0x000088DE:byte_88DE
  FFF6EBA1  FB529C270000      mov.l   #byte_279C, r5  ; XREF OUT: 0x0000279C:byte_279C
  FFF6EBA7  D349              mov.w   r9, [r4]
  FFF6EBA9  E35A              mov.l   r10, [r5]
  FFF6EBAB  6606              mov.l   #0, r6
loc_FFF6EBAD:
  ; XREF IN: 0xFFF6EB86(Code_Near_Jump)
  FFF6EBAD  056771FC          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF6EBB1  EF61              mov.l   r6, r1
  FFF6EBB3  3F6A05            rtsd    #14h, r6-r10
