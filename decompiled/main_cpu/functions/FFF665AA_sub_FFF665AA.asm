; ============================================================================
; Function: sub_FFF665AA
; Address:  0xFFF665AA - 0xFFF665E6 (size=60 bytes, chunks=1)
; Callers (20):
;   <- 0xFFF5D8C2 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DAD1 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DBA0 (sub_FFF5DB98) [Code_Near_Call]
;   <- 0xFFF5F024 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F401 (sub_FFF5F3E3) [Code_Near_Call]
;   <- 0xFFF5FFFF (sub_FFF5FFF0) [Code_Near_Call]
;   <- 0xFFF631FF (sub_FFF631D0) [Code_Near_Call]
;   <- 0xFFF64E3C (sub_FFF64E34) [Code_Near_Call]
;   <- 0xFFF64E9E (sub_FFF64E96) [Code_Near_Call]
;   <- 0xFFF64EE1 (sub_FFF64ED7) [Code_Near_Call]
;   <- 0xFFF650F0 (sub_FFF650D7) [Code_Near_Call]
;   <- 0xFFF6681B (sub_FFF667B6) [Code_Near_Call]
;   <- 0xFFF6A7F8 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6D234 (sub_FFF6D22D) [Code_Near_Call]
;   <- 0xFFF6DEF0 (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E2B8 (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E5A3 (sub_FFF6E59C) [Code_Near_Call]
;   <- 0xFFF6F2AD (sub_FFF6F2A7) [Code_Near_Jump]
;   <- 0xFFF6F6FF (sub_FFF6F6F8) [Code_Near_Call]
;   <- 0xFFF7A8A1 (sub_FFF7A898) [Code_Near_Call]
; ============================================================================

sub_FFF665AA:
  ; XREF IN: 0xFFF5D8C2(Code_Near_Call), 0xFFF5DAD1(Code_Near_Call), 0xFFF5DBA0(Code_Near_Call), 0xFFF5F024(Code_Near_Call), 0xFFF5F401(Code_Near_Call), 0xFFF5FFFF(Code_Near_Call), 0xFFF631FF(Code_Near_Call), 0xFFF64E3C(Code_Near_Call), ... (+12)
  FFF665AA  6040              sub     #4, sp
  FFF665AC  E301              mov.l   r1, 4+var_4[sp]
  FFF665AE  7FB8              clrpsw  i
loc_FFF665B0:
  ; XREF IN: 0xFFF665B5(Code_Near_Jump)
  FFF665B0  FD6A05            mvfc    psw, r5
  FFF665B3  7D05              btst    #10h, r5
  FFF665B5  21FB              bne.b   loc_FFF665B0  ; XREF OUT: 0xFFF665B0:loc_FFF665B0
  FFF665B7  FB42391C0100      mov.l   #byte_11C39, r4  ; XREF OUT: 0x00011C39:byte_11C39
  FFF665BD  5845              movu.b  [r4], r5
  FFF665BF  EC01              mov.l   4+var_4[sp], r1
  FFF665C1  FD2015            mov.b   r5, [r1+]
  FFF665C4  B04D              movu.b  1[r4], r5
  FFF665C6  FD2015            mov.b   r5, [r1+]
  FFF665C9  B0C5              movu.b  2[r4], r5
  FFF665CB  FD2015            mov.b   r5, [r1+]
  FFF665CE  B0CD              movu.b  3[r4], r5
  FFF665D0  FD2015            mov.b   r5, [r1+]
  FFF665D3  B145              movu.b  4[r4], r5
  FFF665D5  FD2015            mov.b   r5, [r1+]
  FFF665D8  B14D              movu.b  5[r4], r5
  FFF665DA  FD2015            mov.b   r5, [r1+]
  FFF665DD  C14106            mov.b   6[r4], [r1]
  FFF665E0  E301              mov.l   r1, 4+var_4[sp]
  FFF665E2  7FA8              setpsw  i
  FFF665E4  6701              rtsd    #1
