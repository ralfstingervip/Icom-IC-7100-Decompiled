; ============================================================================
; Function: sub_FFF62817
; Address:  0xFFF62817 - 0xFFF62870 (size=89 bytes, chunks=1)
; Callers (31):
;   <- 0xFFF62877 (sub_FFF62870) [Code_Near_Jump]
;   <- 0xFFF628A0 (sub_FFF62879) [Code_Near_Jump]
;   <- 0xFFF628AA (sub_FFF628A3) [Code_Near_Jump]
;   <- 0xFFF628B4 (sub_FFF628AD) [Code_Near_Jump]
;   <- 0xFFF62E32 (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF62EDA (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF62F28 (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF62F3D (sub_FFF62F32) [Code_Near_Call]
;   <- 0xFFF62F53 (sub_FFF62F42) [Code_Near_Call]
;   <- 0xFFF62F74 (sub_FFF62F5B) [Code_Near_Call]
;   <- 0xFFF62F8B (sub_FFF62F5B) [Code_Near_Call]
;   <- 0xFFF632E3 (sub_FFF632BA) [Code_Near_Call]
;   <- 0xFFF63364 (sub_FFF63319) [Code_Near_Call]
;   <- 0xFFF63374 (sub_FFF63319) [Code_Near_Call]
;   <- 0xFFF63450 (sub_FFF63429) [Code_Near_Call]
;   <- 0xFFF634FD (sub_FFF634B1) [Code_Near_Call]
;   <- 0xFFF6350D (sub_FFF634B1) [Code_Near_Call]
;   <- 0xFFF635EF (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF6367A (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF636A7 (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF636B5 (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF63D20 (sub_FFF63CF6) [Code_Near_Call]
;   <- 0xFFF64222 (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF6424C (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF6428A (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF642AC (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF643B5 (sub_FFF6438C) [Code_Near_Jump]
;   <- 0xFFF643C9 (sub_FFF643B8) [Code_Near_Call]
;   <- 0xFFF643DE (sub_FFF643D1) [Code_Near_Call]
;   <- 0xFFF643FC (sub_FFF643E3) [Code_Near_Call]
;   <- 0xFFF64414 (sub_FFF643E3) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF5FAC8 (sub_FFF5FAC8) [Code_Near_Call]
;   -> 0xFFF5CE63 (sub_FFF5CE63) [Code_Near_Jump]
; ============================================================================

sub_FFF62817:
  ; XREF IN: 0xFFF62877(Code_Near_Jump), 0xFFF628A0(Code_Near_Jump), 0xFFF628AA(Code_Near_Jump), 0xFFF628B4(Code_Near_Jump), 0xFFF62E32(Code_Near_Call), 0xFFF62EDA(Code_Near_Call), 0xFFF62F28(Code_Near_Call), 0xFFF62F3D(Code_Near_Call), ... (+23)
  FFF62817  6E68              pushm   r6-r8
  FFF62819  EF17              mov.l   r1, r7
  FFF6281B  EF28              mov.l   r2, r8
  FFF6281D  05DA34FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF62821  FB320B1A0100      mov.l   #byte_11A0B, r3  ; XREF OUT: 0x00011A0B:byte_11A0B
  FFF62827  5835              movu.b  [r3], r5
  FFF62829  FB420C1A0100      mov.l   #byte_11A0C, r4  ; XREF OUT: 0x00011A0C:byte_11A0C
  FFF6282F  6215              add     #1, r5
  FFF62831  C335              mov.b   r5, [r3]
  FFF62833  F84401            mov.b   #1, [r4]
  FFF62836  05DE34FD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF6283A  6107              cmp     #0, r7
  FFF6283C  2A06              bgt.b   loc_FFF62842  ; XREF OUT: 0xFFF62842:loc_FFF62842
  FFF6283E  6626              mov.l   #2, r6
  FFF62840  2E12              bra.b   loc_FFF62852  ; XREF OUT: 0xFFF62852:loc_FFF62852
loc_FFF62842:
  ; XREF IN: 0xFFF6283C(Code_Near_Jump), 0xFFF62850(Code_Near_Jump)
  FFF62842  6612              mov.l   #1, r2
  FFF62844  EF71              mov.l   r7, r1
  FFF62846  0582D2FF          bsr.a   sub_FFF5FAC8  ; XREF OUT: 0xFFF5FAC8:sub_FFF5FAC8
  FFF6284A  711600            add     #0, r1, r6
  FFF6284D  15                beq.s   loc_FFF62852  ; XREF OUT: 0xFFF62852:loc_FFF62852
  FFF6284E  6106              cmp     #0, r6
  FFF62850  28F2              bge.b   loc_FFF62842  ; XREF OUT: 0xFFF62842:loc_FFF62842
loc_FFF62852:
  ; XREF IN: 0xFFF62840(Code_Near_Jump), 0xFFF6284D(Code_Near_Jump)
  FFF62852  05A534FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF62856  FB320B1A0100      mov.l   #byte_11A0B, r3  ; XREF OUT: 0x00011A0B:byte_11A0B
  FFF6285C  5835              movu.b  [r3], r5
  FFF6285E  6015              sub     #1, r5
  FFF62860  C335              mov.b   r5, [r3]
  FFF62862  05B234FD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF62866  5B82              movu.b  r8, r2
  FFF62868  EF61              mov.l   r6, r1
  FFF6286A  6F68              popm    r6-r8
  FFF6286C  04F7A5FF          bra.a   sub_FFF5CE63  ; XREF OUT: 0xFFF5CE63:sub_FFF5CE63
