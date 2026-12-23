; ============================================================================
; Function: sub_FFF25E7C
; Address:  0xFFF25E7C - 0xFFF25F11 (size=149 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26665 (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

sub_FFF25E7C:
  ; XREF IN: 0xFFF26665(Code_Near_Call)
  FFF25E7C  7EA6              push.l  r6
  FFF25E7E  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF25E84  5844              movu.b  [r4], r4
  FFF25E86  FB62BED30000      mov.l   #byte_D3BE, r6  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF25E8C  751424            mul     #24h, r4 ; '$'
  FFF25E8F  5B11              movu.b  r1, r1
  FFF25E91  4B46              add     r4, r6
  FFF25E93  6101              cmp     #0, r1
  FFF25E95  2152              bne.b   loc_FFF25EE7  ; XREF OUT: 0xFFF25EE7:loc_FFF25EE7
  FFF25E97  B169              movu.b  5[r6], r1
  FFF25E99  64F1              and     #0Fh, r1
  FFF25E9B  05DE85FE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF25E9F  6141              cmp     #4, r1
  FFF25EA1  17                beq.s   loc_FFF25EA8  ; XREF OUT: 0xFFF25EA8:loc_FFF25EA8
  FFF25EA2  6151              cmp     #5, r1
  FFF25EA4  2017              beq.b   loc_FFF25EBB  ; XREF OUT: 0xFFF25EBB:loc_FFF25EBB
  FFF25EA6  2E27              bra.b   loc_FFF25ECD  ; XREF OUT: 0xFFF25ECD:loc_FFF25ECD
loc_FFF25EA8:
  ; XREF IN: 0xFFF25EA1(Code_Near_Jump)
  FFF25EA8  B1E5              movu.b  6[r6], r5
  FFF25EAA  FB22F4B6F9FF      mov.l   #unk_FFF9B6F4, r2  ; XREF OUT: 0xFFF9B6F4:unk_FFF9B6F4
  FFF25EB0  6D95              shll    #19h, r5
  FFF25EB2  69E5              shlr    #1Eh, r5
  FFF25EB4  5B54              movu.b  r5, r4
  FFF25EB6  FEC423            movu.b  [r4, r2], r3
  FFF25EB9  2E16              bra.b   loc_FFF25ECF  ; XREF OUT: 0xFFF25ECF:loc_FFF25ECF
loc_FFF25EBB:
  ; XREF IN: 0xFFF25EA4(Code_Near_Jump)
  FFF25EBB  B1E5              movu.b  6[r6], r5
  FFF25EBD  FB22F8B6F9FF      mov.l   #unk_FFF9B6F8, r2  ; XREF OUT: 0xFFF9B6F8:unk_FFF9B6F8
  FFF25EC3  6DB5              shll    #1Bh, r5
  FFF25EC5  69E5              shlr    #1Eh, r5
  FFF25EC7  5B54              movu.b  r5, r4
  FFF25EC9  FEC423            movu.b  [r4, r2], r3
  FFF25ECC  0B                bra.s   loc_FFF25ECF  ; XREF OUT: 0xFFF25ECF:loc_FFF25ECF
loc_FFF25ECD:
  ; XREF IN: 0xFFF25EA6(Code_Near_Jump)
  FFF25ECD  6603              mov.l   #0, r3
loc_FFF25ECF:
  ; XREF IN: 0xFFF25EB9(Code_Near_Jump), 0xFFF25ECC(Code_Near_Jump)
  FFF25ECF  FB22F0B10000      mov.l   #byte_B1F0, r2  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25ED5  59243A            movu.b  3Ah[r2], r4
  FFF25ED8  6473              and     #7, r3
  FFF25EDA  75241F            and     #1Fh, r4
  FFF25EDD  6C53              shll    #5, r3
  FFF25EDF  5734              or      r3, r4
  FFF25EE1  C7243A            mov.b   r4, 3Ah[r2]
  FFF25EE4  3F6601            rtsd    #4, r6-r6
loc_FFF25EE7:
  ; XREF IN: 0xFFF25E95(Code_Near_Jump)
  FFF25EE7  B1E5              movu.b  6[r6], r5
  FFF25EE9  FB32FBB6F9FF      mov.l   #unk_FFF9B6FB, r3  ; XREF OUT: 0xFFF9B6FB:unk_FFF9B6FB
  FFF25EEF  6DB5              shll    #1Bh, r5
  FFF25EF1  69E5              shlr    #1Eh, r5
  FFF25EF3  5B54              movu.b  r5, r4
  FFF25EF5  FEC435            movu.b  [r4, r3], r5
  FFF25EF8  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25EFE  593429            movu.b  29h[r3], r4
  FFF25F01  6435              and     #3, r5
  FFF25F03  7624CF00          and     #0CFh, r4
  FFF25F07  6C45              shll    #4, r5
  FFF25F09  5754              or      r5, r4
  FFF25F0B  C73429            mov.b   r4, 29h[r3]
  FFF25F0E  3F6601            rtsd    #4, r6-r6
