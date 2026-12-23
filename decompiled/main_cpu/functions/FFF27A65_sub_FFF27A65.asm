; ============================================================================
; Function: sub_FFF27A65
; Address:  0xFFF27A65 - 0xFFF27B3C (size=215 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF2677D (sub_FFF2677D) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF27959 (sub_FFF27959) [Code_Near_Call]
;   -> 0xFFF1A920 (sub_FFF1A920) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9E8C4: '280k'
; ============================================================================

sub_FFF27A65:
  ; XREF IN: 0xFFF84798(Data_Offset)
  FFF27A65  6E68              pushm   r6-r8
  FFF27A67  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF27A6D  B241              movu.b  8[r4], r1
  FFF27A6F  F54709            btst    #7, 9[r4].b
  FFF27A72  FCDB22            scgeu.l r2
  FFF27A75  64F1              and     #0Fh, r1
  FFF27A77  05106AFE          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF27A7B  FB32C8BAF9FF      mov.l   #unk_FFF9BAC8, r3  ; XREF OUT: 0xFFF9BAC8:unk_FFF9BAC8
  FFF27A81  FEC135            movu.b  [r1, r3], r5
  FFF27A84  FB62F0B10000      mov.l   #byte_B1F0, r6  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF27A8A  5963B2            movu.b  0B2h[r6], r3
  FFF27A8D  6475              and     #7, r5
  FFF27A8F  75231F            and     #1Fh, r3
  FFF27A92  6C55              shll    #5, r5
  FFF27A94  5753              or      r5, r3
  FFF27A96  6607              mov.l   #0, r7
  FFF27A98  EF18              mov.l   r1, r8
  FFF27A9A  C763B2            mov.b   r3, 0B2h[r6]
  FFF27A9D  6171              cmp     #7, r1
  FFF27A9F  203C              beq.b   loc_FFF27ADB  ; XREF OUT: 0xFFF27ADB:loc_FFF27ADB
  FFF27AA1  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF27AA7  B247              movu.b  8[r4], r7
  FFF27AA9  FB42D0BAF9FF      mov.l   #unk_FFF9BAD0, r4  ; XREF OUT: 0xFFF9BAD0:unk_FFF9BAD0
  FFF27AAF  6847              shlr    #4, r7
  FFF27AB1  5B73              movu.b  r7, r3
  FFF27AB3  FEC345            movu.b  [r3, r4], r5
  FFF27AB6  5964B2            movu.b  0B2h[r6], r4
  FFF27AB9  6435              and     #3, r5
  FFF27ABB  7624E700          and     #0E7h, r4
  FFF27ABF  6C35              shll    #3, r5
  FFF27AC1  5754              or      r5, r4
  FFF27AC3  C764B2            mov.b   r4, 0B2h[r6]
  FFF27AC6  FB4262340000      mov.l   #byte_3462, r4  ; XREF OUT: 0x00003462:byte_3462
  FFF27ACC  B849              movu.w  2[r4], r1
  FFF27ACE  FB22B1B20000      mov.l   #byte_B2B1, r2  ; XREF OUT: 0x0000B2B1:byte_B2B1
  FFF27AD4  6603              mov.l   #0, r3
  FFF27AD6  39A7EC            bsr.w   sub_FFF2677D  ; XREF OUT: 0xFFF2677D:sub_FFF2677D
  FFF27AD9  2E1C              bra.b   loc_FFF27AF5  ; XREF OUT: 0xFFF27AF5:loc_FFF27AF5
loc_FFF27ADB:
  ; XREF IN: 0xFFF27A9F(Code_Near_Jump)
  FFF27ADB  5965B2            movu.b  0B2h[r6], r5
  FFF27ADE  FB22C4E8F9FF      mov.l   #a280k, r2; "280k"  ; XREF OUT: 0xFFF9E8C4:a280k
  FFF27AE4  7625E700          and     #0E7h, r5
  FFF27AE8  C765B2            mov.b   r5, 0B2h[r6]
  FFF27AEB  FB12B1B20000      mov.l   #byte_B2B1, r1  ; XREF OUT: 0x0000B2B1:byte_B2B1
  FFF27AF1  051630FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
loc_FFF27AF5:
  ; XREF IN: 0xFFF27AD9(Code_Near_Jump)
  FFF27AF5  FB12A3B20000      mov.l   #byte_B2A3, r1  ; XREF OUT: 0x0000B2A3:byte_B2A3
  FFF27AFB  395EFE            bsr.w   sub_FFF27959  ; XREF OUT: 0xFFF27959:sub_FFF27959
  FFF27AFE  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF27B04  5851              movu.b  [r5], r1
  FFF27B06  5B73              movu.b  r7, r3
  FFF27B08  EF82              mov.l   r8, r2
  FFF27B0A  05162EFF          bsr.a   sub_FFF1A920  ; XREF OUT: 0xFFF1A920:sub_FFF1A920
  FFF27B0E  7551FF            cmp     #-1, r1
  FFF27B11  210F              bne.b   loc_FFF27B20  ; XREF OUT: 0xFFF27B20:loc_FFF27B20
  FFF27B13  5965B2            movu.b  0B2h[r6], r5
  FFF27B16  7625F900          and     #0F9h, r5
  FFF27B1A  C765B2            mov.b   r5, 0B2h[r6]
  FFF27B1D  3F6803            rtsd    #0Ch, r6-r8
loc_FFF27B20:
  ; XREF IN: 0xFFF27B11(Code_Near_Jump)
  FFF27B20  FB42D3BAF9FF      mov.l   #unk_FFF9BAD3, r4  ; XREF OUT: 0xFFF9BAD3:unk_FFF9BAD3
  FFF27B26  FEC145            movu.b  [r1, r4], r5
  FFF27B29  5964B2            movu.b  0B2h[r6], r4
  FFF27B2C  6435              and     #3, r5
  FFF27B2E  7624F900          and     #0F9h, r4
  FFF27B32  6C15              shll    #1, r5
  FFF27B34  5754              or      r5, r4
  FFF27B36  C764B2            mov.b   r4, 0B2h[r6]
  FFF27B39  3F6803            rtsd    #0Ch, r6-r8
