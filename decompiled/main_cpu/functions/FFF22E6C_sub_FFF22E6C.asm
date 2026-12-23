; ============================================================================
; Function: sub_FFF22E6C
; Address:  0xFFF22E6C - 0xFFF22E7F (size=232 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF22E81 (sub_FFF22E7F) [Code_Near_Jump]
; Callees (10):
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF3BD76 (sub_FFF3BD76) [Code_Near_Call]
;   -> 0xFFF68C74 (sub_FFF68C74) [Code_Near_Call]
;   -> 0xFFF0E697 (sub_FFF0E697) [Code_Near_Call]
;   -> 0xFFF1860C (sub_FFF1860C) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF22E6C..0xFFF22E7F ---
sub_FFF22E6C:
  ; XREF IN: 0xFFF7F5E4(Data_Offset)
  FFF22E6C  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF22E72  5845              movu.b  [r4], r5
  FFF22E74  6611              mov.l   #1, r1
  FFF22E76  755530            cmp     #30h, r5 ; '0'
  FFF22E79  13                beq.s   loc_FFF22E7C  ; XREF OUT: 0xFFF22E7C:loc_FFF22E7C
  FFF22E7A  6621              mov.l   #2, r1
loc_FFF22E7C:
  ; XREF IN: 0xFFF22E79(Code_Near_Jump)
  FFF22E7C  381BFF            bra.w   loc_FFF22D97  ; XREF OUT: 0xFFF22D97:loc_FFF22D97
; --- Chunk 0xFFF22D97..0xFFF22E6C ---
loc_FFF22D97:
  ; XREF IN: 0xFFF22E7C(Code_Near_Jump), 0xFFF22E81(Code_Near_Jump)
  FFF22D97  6E69              pushm   r6-r9
  FFF22D99  EF16              mov.l   r1, r6
  FFF22D9B  66E1              mov.l   #0Eh, r1
  FFF22D9D  05238604          bsr.a   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF22DA1  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF22DA7  EF17              mov.l   r1, r7
  FFF22DA9  B3D9              movu.b  0Fh[r5], r1
  FFF22DAB  5B69              movu.b  r6, r9
  FFF22DAD  64F1              and     #0Fh, r1
  FFF22DAF  05CAB6FE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF22DB3  EF18              mov.l   r1, r8
  FFF22DB5  05FBC801          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF22DB9  051CC701          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF22DBD  6606              mov.l   #0, r6
  FFF22DBF  6109              cmp     #0, r9
  FFF22DC1  11                beq.s   loc_FFF22DCA  ; XREF OUT: 0xFFF22DCA:loc_FFF22DCA
  FFF22DC2  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF22DC8  5856              movu.b  [r5], r6
loc_FFF22DCA:
  ; XREF IN: 0xFFF22DC1(Code_Near_Jump)
  FFF22DCA  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF22DD0  B959              movu.w  0Ah[r5], r1
  FFF22DD2  05A48F01          bsr.a   sub_FFF3BD76  ; XREF OUT: 0xFFF3BD76:sub_FFF3BD76
  FFF22DD6  6101              cmp     #0, r1
  FFF22DD8  216B              bne.b   loc_FFF22E43  ; XREF OUT: 0xFFF22E43:loc_FFF22E43
  FFF22DDA  6107              cmp     #0, r7
  FFF22DDC  2167              bne.b   loc_FFF22E43  ; XREF OUT: 0xFFF22E43:loc_FFF22E43
  FFF22DDE  EF61              mov.l   r6, r1
  FFF22DE0  05945E04          bsr.a   sub_FFF68C74  ; XREF OUT: 0xFFF68C74:sub_FFF68C74
  FFF22DE4  6101              cmp     #0, r1
  FFF22DE6  215D              bne.b   loc_FFF22E43  ; XREF OUT: 0xFFF22E43:loc_FFF22E43
  FFF22DE8  05AFB8FE          bsr.a   sub_FFF0E697  ; XREF OUT: 0xFFF0E697:sub_FFF0E697
  FFF22DEC  6111              cmp     #1, r1
  FFF22DEE  2055              beq.b   loc_FFF22E43  ; XREF OUT: 0xFFF22E43:loc_FFF22E43
  FFF22DF0  6118              cmp     #1, r8
  FFF22DF2  2051              beq.b   loc_FFF22E43  ; XREF OUT: 0xFFF22E43:loc_FFF22E43
  FFF22DF4  6128              cmp     #2, r8
  FFF22DF6  204D              beq.b   loc_FFF22E43  ; XREF OUT: 0xFFF22E43:loc_FFF22E43
  FFF22DF8  6168              cmp     #6, r8
  FFF22DFA  2049              beq.b   loc_FFF22E43  ; XREF OUT: 0xFFF22E43:loc_FFF22E43
  FFF22DFC  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF22E02  F55710            btst    #7, 10h[r5].b
  FFF22E05  213E              bne.b   loc_FFF22E43  ; XREF OUT: 0xFFF22E43:loc_FFF22E43
  FFF22E07  050558FF          bsr.a   sub_FFF1860C  ; XREF OUT: 0xFFF1860C:sub_FFF1860C
  FFF22E0B  6101              cmp     #0, r1
  FFF22E0D  2036              beq.b   loc_FFF22E43  ; XREF OUT: 0xFFF22E43:loc_FFF22E43
  FFF22E0F  6109              cmp     #0, r9
  FFF22E11  2110              bne.b   loc_FFF22E21  ; XREF OUT: 0xFFF22E21:loc_FFF22E21
  FFF22E13  FB22AE2EF2FF      mov.l   #sub_FFF22EAE, r2  ; XREF OUT: 0xFFF22EAE:sub_FFF22EAE
  FFF22E19  FB12932EF2FF      mov.l   #sub_FFF22E93, r1  ; XREF OUT: 0xFFF22E93:sub_FFF22E93
  FFF22E1F  2E17              bra.b   loc_FFF22E36  ; XREF OUT: 0xFFF22E36:loc_FFF22E36
loc_FFF22E21:
  ; XREF IN: 0xFFF22E11(Code_Near_Jump)
  FFF22E21  FB12842EF2FF      mov.l   #sub_FFF22E84, r1  ; XREF OUT: 0xFFF22E84:sub_FFF22E84
  FFF22E27  FB229C2EF2FF      mov.l   #sub_FFF22E9C, r2  ; XREF OUT: 0xFFF22E9C:sub_FFF22E9C
  FFF22E2D  6129              cmp     #2, r9
  FFF22E2F  17                beq.s   loc_FFF22E36  ; XREF OUT: 0xFFF22E36:loc_FFF22E36
  FFF22E30  6604              mov.l   #0, r4
  FFF22E32  7543C8            mov.l   #-38h, r3
  FFF22E35  0E                bra.s   loc_FFF22E3B  ; XREF OUT: 0xFFF22E3B:loc_FFF22E3B
loc_FFF22E36:
  ; XREF IN: 0xFFF22E1F(Code_Near_Jump), 0xFFF22E2F(Code_Near_Jump)
  FFF22E36  6604              mov.l   #0, r4
  FFF22E38  75437D            mov.l   #7Dh, r3 ; '}'
loc_FFF22E3B:
  ; XREF IN: 0xFFF22E35(Code_Near_Jump)
  FFF22E3B  3915BE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22E3E  6611              mov.l   #1, r1
  FFF22E40  3F6904            rtsd    #10h, r6-r9
loc_FFF22E43:
  ; XREF IN: 0xFFF22DD8(Code_Near_Jump), 0xFFF22DDC(Code_Near_Jump), 0xFFF22DE6(Code_Near_Jump), 0xFFF22DEE(Code_Near_Jump), 0xFFF22DF2(Code_Near_Jump), 0xFFF22DF6(Code_Near_Jump), 0xFFF22DFA(Code_Near_Jump), 0xFFF22E05(Code_Near_Jump), ... (+1)
  FFF22E43  6107              cmp     #0, r7
  FFF22E45  200F              beq.b   loc_FFF22E54  ; XREF OUT: 0xFFF22E54:loc_FFF22E54
  FFF22E47  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF22E4D  F457              btst    #7, [r5].b
  FFF22E4F  1D                bne.s   loc_FFF22E54  ; XREF OUT: 0xFFF22E54:loc_FFF22E54
  FFF22E50  05A38504          bsr.a   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
loc_FFF22E54:
  ; XREF IN: 0xFFF22E45(Code_Near_Jump), 0xFFF22E4F(Code_Near_Jump)
  FFF22E54  6119              cmp     #1, r9
  FFF22E56  2111              bne.b   loc_FFF22E67  ; XREF OUT: 0xFFF22E67:loc_FFF22E67
  FFF22E58  6602              mov.l   #0, r2
  FFF22E5A  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF22E60  6614              mov.l   #1, r4
  FFF22E62  EF23              mov.l   r2, r3
  FFF22E64  39ECBD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF22E67:
  ; XREF IN: 0xFFF22E56(Code_Near_Jump)
  FFF22E67  6621              mov.l   #2, r1
  FFF22E69  3F6904            rtsd    #10h, r6-r9
