; ============================================================================
; Function: sub_FFF6F593
; Address:  0xFFF6F593 - 0xFFF6F638 (size=165 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF430C8 (sub_FFF430BC) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF6DDD7 (sub_FFF6DDD7) [Code_Near_Call]
;   -> 0xFFF6F6F8 (sub_FFF6F6F8) [Code_Near_Call]
;   -> 0xFFF6F81B (sub_FFF6F81B) [Code_Near_Call]
;   -> 0xFFF6F9FF (sub_FFF6F9FF) [Code_Near_Call]
;   -> 0xFFF6FC00 (sub_FFF6FC00) [Code_Near_Call]
;   -> 0xFFF6FD3E (sub_FFF6FD3E) [Code_Near_Call]
;   -> 0xFFF6F7EF (sub_FFF6F7EF) [Code_Near_Call]
; ============================================================================

sub_FFF6F593:
  ; XREF IN: 0xFFF430C8(Code_Near_Call)
  FFF6F593  6E67              pushm   r6-r7
  FFF6F595  6040              sub     #4, sp
  FFF6F597  0540E8FF          bsr.a   sub_FFF6DDD7  ; XREF OUT: 0xFFF6DDD7:sub_FFF6DDD7
  FFF6F59B  FB729A270100      mov.l   #byte_1279A, r7  ; XREF OUT: 0x0001279A:byte_1279A
  FFF6F5A1  5875              movu.b  [r7], r5
  FFF6F5A3  6105              cmp     #0, r5
  FFF6F5A5  3B8E00            bne.w   loc_FFF6F633  ; XREF OUT: 0xFFF6F633:loc_FFF6F633
  FFF6F5A8  6101              cmp     #0, r1
  FFF6F5AA  2124              bne.b   loc_FFF6F5CE  ; XREF OUT: 0xFFF6F5CE:loc_FFF6F5CE
  FFF6F5AC  FB52682A0000      mov.l   #byte_2A68, r5  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6F5B2  F457              btst    #7, [r5].b
  FFF6F5B4  211A              bne.b   loc_FFF6F5CE  ; XREF OUT: 0xFFF6F5CE:loc_FFF6F5CE
  FFF6F5B6  FB4296270100      mov.l   #byte_12796, r4  ; XREF OUT: 0x00012796:byte_12796
  FFF6F5BC  CC45              mov.b   [r4], r5
  FFF6F5BE  6105              cmp     #0, r5
  FFF6F5C0  2A0E              bgt.b   loc_FFF6F5CE  ; XREF OUT: 0xFFF6F5CE:loc_FFF6F5CE
  FFF6F5C2  FB4299270100      mov.l   #byte_12799, r4  ; XREF OUT: 0x00012799:byte_12799
  FFF6F5C8  5845              movu.b  [r4], r5
  FFF6F5CA  6105              cmp     #0, r5
  FFF6F5CC  2067              beq.b   loc_FFF6F633  ; XREF OUT: 0xFFF6F633:loc_FFF6F633
loc_FFF6F5CE:
  ; XREF IN: 0xFFF6F5AA(Code_Near_Jump), 0xFFF6F5B4(Code_Near_Jump), 0xFFF6F5C0(Code_Near_Jump)
  FFF6F5CE  6606              mov.l   #0, r6
  FFF6F5D0  C306              mov.b   r6, 4+var_4[sp]
  FFF6F5D2  392601            bsr.w   sub_FFF6F6F8  ; XREF OUT: 0xFFF6F6F8:sub_FFF6F6F8
  FFF6F5D5  FB4296270100      mov.l   #byte_12796, r4  ; XREF OUT: 0x00012796:byte_12796
  FFF6F5DB  CC45              mov.b   [r4], r5
  FFF6F5DD  6105              cmp     #0, r5
  FFF6F5DF  2B3A              ble.b   loc_FFF6F619  ; XREF OUT: 0xFFF6F619:loc_FFF6F619
  FFF6F5E1  6115              cmp     #1, r5
  FFF6F5E3  17                beq.s   loc_FFF6F5EA  ; XREF OUT: 0xFFF6F5EA:loc_FFF6F5EA
  FFF6F5E4  6125              cmp     #2, r5
  FFF6F5E6  201F              beq.b   loc_FFF6F605  ; XREF OUT: 0xFFF6F605:loc_FFF6F605
  FFF6F5E8  2E24              bra.b   loc_FFF6F60C  ; XREF OUT: 0xFFF6F60C:loc_FFF6F60C
loc_FFF6F5EA:
  ; XREF IN: 0xFFF6F5E3(Code_Near_Jump)
  FFF6F5EA  FB4298270100      mov.l   #byte_12798, r4  ; XREF OUT: 0x00012798:byte_12798
  FFF6F5F0  5845              movu.b  [r4], r5
  FFF6F5F2  6125              cmp     #2, r5
  FFF6F5F4  2807              bge.b   loc_FFF6F5FB  ; XREF OUT: 0xFFF6F5FB:loc_FFF6F5FB
  FFF6F5F6  392502            bsr.w   sub_FFF6F81B  ; XREF OUT: 0xFFF6F81B:sub_FFF6F81B
  FFF6F5F9  EF16              mov.l   r1, r6
loc_FFF6F5FB:
  ; XREF IN: 0xFFF6F5F4(Code_Near_Jump)
  FFF6F5FB  6106              cmp     #0, r6
  FFF6F5FD  2117              bne.b   loc_FFF6F614  ; XREF OUT: 0xFFF6F614:loc_FFF6F614
  FFF6F5FF  EF01              mov.l   sp, r1
  FFF6F601  39FE03            bsr.w   sub_FFF6F9FF  ; XREF OUT: 0xFFF6F9FF:sub_FFF6F9FF
  FFF6F604  0E                bra.s   loc_FFF6F60A  ; XREF OUT: 0xFFF6F60A:loc_FFF6F60A
loc_FFF6F605:
  ; XREF IN: 0xFFF6F5E6(Code_Near_Jump)
  FFF6F605  6601              mov.l   #0, r1
  FFF6F607  39F905            bsr.w   sub_FFF6FC00  ; XREF OUT: 0xFFF6FC00:sub_FFF6FC00
loc_FFF6F60A:
  ; XREF IN: 0xFFF6F604(Code_Near_Jump)
  FFF6F60A  EF16              mov.l   r1, r6
loc_FFF6F60C:
  ; XREF IN: 0xFFF6F5E8(Code_Near_Jump)
  FFF6F60C  6106              cmp     #0, r6
  FFF6F60E  1E                bne.s   loc_FFF6F614  ; XREF OUT: 0xFFF6F614:loc_FFF6F614
  FFF6F60F  5805              movu.b  4+var_4[sp], r5
  FFF6F611  6105              cmp     #0, r5
  FFF6F613  1E                bne.s   loc_FFF6F619  ; XREF OUT: 0xFFF6F619:loc_FFF6F619
loc_FFF6F614:
  ; XREF IN: 0xFFF6F5FD(Code_Near_Jump), 0xFFF6F60E(Code_Near_Jump)
  FFF6F614  EF61              mov.l   r6, r1
  FFF6F616  392807            bsr.w   sub_FFF6FD3E  ; XREF OUT: 0xFFF6FD3E:sub_FFF6FD3E
loc_FFF6F619:
  ; XREF IN: 0xFFF6F5DF(Code_Near_Jump), 0xFFF6F613(Code_Near_Jump)
  FFF6F619  39D601            bsr.w   sub_FFF6F7EF  ; XREF OUT: 0xFFF6F7EF:sub_FFF6F7EF
  FFF6F61C  FB4299270100      mov.l   #byte_12799, r4  ; XREF OUT: 0x00012799:byte_12799
  FFF6F622  5845              movu.b  [r4], r5
  FFF6F624  6105              cmp     #0, r5
  FFF6F626  200D              beq.b   loc_FFF6F633  ; XREF OUT: 0xFFF6F633:loc_FFF6F633
  FFF6F628  F84400            mov.b   #0, [r4]
  FFF6F62B  F87401            mov.b   #1, [r7]
  FFF6F62E  6601              mov.l   #0, r1
  FFF6F630  39D005            bsr.w   sub_FFF6FC00  ; XREF OUT: 0xFFF6FC00:sub_FFF6FC00
loc_FFF6F633:
  ; XREF IN: 0xFFF6F5A5(Code_Near_Jump), 0xFFF6F5CC(Code_Near_Jump), 0xFFF6F626(Code_Near_Jump)
  FFF6F633  5871              movu.b  [r7], r1
  FFF6F635  3F6703            rtsd    #0Ch, r6-r7
