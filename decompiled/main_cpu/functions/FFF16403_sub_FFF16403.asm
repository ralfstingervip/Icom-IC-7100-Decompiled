; ============================================================================
; Function: sub_FFF16403
; Address:  0xFFF16403 - 0xFFF1647D (size=122 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1599B (sub_FFF158E9) [Code_Near_Call]
;   <- 0xFFF1630F (sub_FFF162F9) [Code_Near_Call]
;   <- 0xFFF163E7 (sub_FFF1632A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF15FD6 (sub_FFF15FD6) [Code_Near_Call]
; ============================================================================

sub_FFF16403:
  ; XREF IN: 0xFFF1599B(Code_Near_Call), 0xFFF1630F(Code_Near_Call), 0xFFF163E7(Code_Near_Call)
  FFF16403  6E68              pushm   r6-r8
  FFF16405  6040              sub     #4, sp
  FFF16407  FBF250050000      mov.l   #byte_550, r15  ; XREF OUT: 0x00000550:byte_550
  FFF1640D  59F2A1            movu.b  0A1h[r15], r2
  FFF16410  6618              mov.l   #1, r8
  FFF16412  6122              cmp     #2, r2
  FFF16414  2019              beq.b   loc_FFF1642D  ; XREF OUT: 0xFFF1642D:loc_FFF1642D
  FFF16416  6132              cmp     #3, r2
  FFF16418  2015              beq.b   loc_FFF1642D  ; XREF OUT: 0xFFF1642D:loc_FFF1642D
  FFF1641A  6152              cmp     #5, r2
  FFF1641C  2011              beq.b   loc_FFF1642D  ; XREF OUT: 0xFFF1642D:loc_FFF1642D
  FFF1641E  6162              cmp     #6, r2
  FFF16420  200D              beq.b   loc_FFF1642D  ; XREF OUT: 0xFFF1642D:loc_FFF1642D
  FFF16422  6182              cmp     #8, r2
  FFF16424  2154              bne.b   loc_FFF16478  ; XREF OUT: 0xFFF16478:loc_FFF16478
  FFF16426  FB32FCF0F7FF      mov.l   #unk_FFF7F0FC, r3  ; XREF OUT: 0xFFF7F0FC:unk_FFF7F0FC
  FFF1642C  0F                bra.s   loc_FFF16433  ; XREF OUT: 0xFFF16433:loc_FFF16433
loc_FFF1642D:
  ; XREF IN: 0xFFF16414(Code_Near_Jump), 0xFFF16418(Code_Near_Jump), 0xFFF1641C(Code_Near_Jump), 0xFFF16420(Code_Near_Jump)
  FFF1642D  FB32FCEAF7FF      mov.l   #unk_FFF7EAFC, r3  ; XREF OUT: 0xFFF7EAFC:unk_FFF7EAFC
loc_FFF16433:
  ; XREF IN: 0xFFF1642C(Code_Near_Jump)
  FFF16433  FB42DDACF9FF      mov.l   #(a1234567890Abcd+10h), r4; ""  ; XREF OUT: 0xFFF9ACDD
  FFF16439  FEC245            movu.b  [r2, r4], r5
  FFF1643C  59F2A3            movu.b  0A3h[r15], r2
  FFF1643F  751560            mul     #60h, r5 ; '`'
  FFF16442  6C32              shll    #3, r2
  FFF16444  4B25              add     r2, r5
  FFF16446  4B53              add     r5, r3
  FFF16448  5837              movu.b  [r3], r7
  FFF1644A  B03E              movu.b  1[r3], r6
  FFF1644C  6614              mov.l   #1, r4
  FFF1644E  6107              cmp     #0, r7
  FFF16450  13                beq.s   loc_FFF16453  ; XREF OUT: 0xFFF16453:loc_FFF16453
  FFF16451  6624              mov.l   #2, r4
loc_FFF16453:
  ; XREF IN: 0xFFF16450(Code_Near_Jump)
  FFF16453  A83A              mov.l   4[r3], r2
  FFF16455  EF01              mov.l   sp, r1
  FFF16457  49F2A6            add     0A6h[r15], r2
  FFF1645A  EF43              mov.l   r4, r3
  FFF1645C  7F8F              smovf
  FFF1645E  FBF250050000      mov.l   #byte_550, r15  ; XREF OUT: 0x00000550:byte_550
  FFF16464  45F6A6            cmp     0A6h[r15], r6
  FFF16467  2011              beq.b   loc_FFF16478  ; XREF OUT: 0xFFF16478:loc_FFF16478
  FFF16469  5805              movu.b  4+var_4[sp], r5
  FFF1646B  755520            cmp     #20h, r5 ; ' '
  FFF1646E  12                beq.s   loc_FFF16478  ; XREF OUT: 0xFFF16478:loc_FFF16478
  FFF1646F  EF01              mov.l   sp, r1
  FFF16471  EF72              mov.l   r7, r2
  FFF16473  3963FB            bsr.w   sub_FFF15FD6  ; XREF OUT: 0xFFF15FD6:sub_FFF15FD6
  FFF16476  6608              mov.l   #0, r8
loc_FFF16478:
  ; XREF IN: 0xFFF16424(Code_Near_Jump), 0xFFF16467(Code_Near_Jump), 0xFFF1646E(Code_Near_Jump)
  FFF16478  EF81              mov.l   r8, r1
  FFF1647A  3F6804            rtsd    #10h, r6-r8
