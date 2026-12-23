; ============================================================================
; Function: sub_FFF1EEDF
; Address:  0xFFF1EEDF - 0xFFF1EF17 (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1EED1 (sub_FFF1EEBE) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF1EF1E (sub_FFF1EF1E) [Code_Near_Call]
; ============================================================================

sub_FFF1EEDF:
  ; XREF IN: 0xFFF1EED1(Code_Near_Call)
  FFF1EEDF  7EA6              push.l  r6
  FFF1EEE1  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF1EEE7  6616              mov.l   #1, r6
  FFF1EEE9  F454              btst    #4, [r5].b
  FFF1EEEB  201F              beq.b   loc_FFF1EF0A  ; XREF OUT: 0xFFF1EF0A:loc_FFF1EF0A
  FFF1EEED  F455              btst    #5, [r5].b
  FFF1EEEF  211B              bne.b   loc_FFF1EF0A  ; XREF OUT: 0xFFF1EF0A:loc_FFF1EF0A
  FFF1EEF1  F456              btst    #6, [r5].b
  FFF1EEF3  2117              bne.b   loc_FFF1EF0A  ; XREF OUT: 0xFFF1EF0A:loc_FFF1EF0A
  FFF1EEF5  FB221EEFF1FF      mov.l   #sub_FFF1EF1E, r2  ; XREF OUT: 0xFFF1EF1E:sub_FFF1EF1E
  FFF1EEFB  FB1217EFF1FF      mov.l   #sub_FFF1EF17, r1  ; XREF OUT: 0xFFF1EF17:sub_FFF1EF17
  FFF1EF01  6604              mov.l   #0, r4
  FFF1EF03  75437D            mov.l   #7Dh, r3 ; '}'
  FFF1EF06  394AFD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1EF09  09                bra.s   loc_FFF1EF12  ; XREF OUT: 0xFFF1EF12:loc_FFF1EF12
loc_FFF1EF0A:
  ; XREF IN: 0xFFF1EEEB(Code_Near_Jump), 0xFFF1EEEF(Code_Near_Jump), 0xFFF1EEF3(Code_Near_Jump)
  FFF1EF0A  391400            bsr.w   sub_FFF1EF1E  ; XREF OUT: 0xFFF1EF1E:sub_FFF1EF1E
  FFF1EF0D  6121              cmp     #2, r1
  FFF1EF0F  1B                bne.s   loc_FFF1EF12  ; XREF OUT: 0xFFF1EF12:loc_FFF1EF12
  FFF1EF10  6626              mov.l   #2, r6
loc_FFF1EF12:
  ; XREF IN: 0xFFF1EF09(Code_Near_Jump), 0xFFF1EF0F(Code_Near_Jump)
  FFF1EF12  EF61              mov.l   r6, r1
  FFF1EF14  3F6601            rtsd    #4, r6-r6
