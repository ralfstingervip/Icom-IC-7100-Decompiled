; ============================================================================
; Function: sub_FFF1623B
; Address:  0xFFF1623B - 0xFFF162F9 (size=190 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF15AB9 (sub_FFF158E9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF16207 (sub_FFF16207) [Code_Near_Call]
;   -> 0xFFF1746F (sub_FFF1746F) [Code_Near_Call]
; ============================================================================

sub_FFF1623B:
  ; XREF IN: 0xFFF15AB9(Code_Near_Call)
  FFF1623B  6E68              pushm   r6-r8
  FFF1623D  6040              sub     #4, sp
  FFF1623F  FB82E0050000      mov.l   #byte_5E0, r8  ; XREF OUT: 0x000005E0:byte_5E0
  FFF16245  EC87              mov.l   [r8], r7
  FFF16247  598511            movu.b  11h[r8], r5
  FFF1624A  6616              mov.l   #1, r6
  FFF1624C  498705            add     5[r8], r7
  FFF1624F  6105              cmp     #0, r5
  FFF16251  2150              bne.b   loc_FFF162A1  ; XREF OUT: 0xFFF162A1:loc_FFF162A1
  FFF16253  39B4FF            bsr.w   sub_FFF16207  ; XREF OUT: 0xFFF16207:sub_FFF16207
  FFF16256  FDA112            shar    #1, r1, r2
  FFF16259  FB520CE8F7FF      mov.l   #unk_FFF7E80C, r5  ; XREF OUT: 0xFFF7E80C:unk_FFF7E80C
  FFF1625F  FDC423            shll    #4, r2, r3
  FFF16262  FEC354            movu.b  [r3, r5], r4
  FFF16265  6124              cmp     #2, r4
  FFF16267  2805              bge.b   loc_FFF1626C  ; XREF OUT: 0xFFF1626C:loc_FFF1626C
  FFF16269  388B00            bra.w   loc_FFF162F4  ; XREF OUT: 0xFFF162F4:loc_FFF162F4
loc_FFF1626C:
  ; XREF IN: 0xFFF16267(Code_Near_Jump)
  FFF1626C  598508            movu.b  8[r8], r5
  FFF1626F  6105              cmp     #0, r5
  FFF16271  1D                bne.s   loc_FFF16276  ; XREF OUT: 0xFFF16276:loc_FFF16276
  FFF16272  F9850500          mov.w   #0, 0Ah[r8]
loc_FFF16276:
  ; XREF IN: 0xFFF16271(Code_Near_Jump)
  FFF16276  5D8F05            movu.w  0Ah[r8], r15
  FFF16279  6014              sub     #1, r4
  FFF1627B  621F              add     #1, r15
  FFF1627D  D78F05            mov.w   r15, 0Ah[r8]
  FFF16280  5FFF              movu.w  r15, r15
  FFF16282  474F              cmp     r4, r15
  FFF16284  2B07              ble.b   loc_FFF1628B  ; XREF OUT: 0xFFF1628B:loc_FFF1628B
  FFF16286  660F              mov.l   #0, r15
  FFF16288  D78F05            mov.w   r15, 0Ah[r8]
loc_FFF1628B:
  ; XREF IN: 0xFFF16284(Code_Near_Jump)
  FFF1628B  71212F            add     #2Fh, r2, r1 ; '/'
  FFF1628E  EF03              mov.l   sp, r3
  FFF16290  5B11              movu.b  r1, r1
  FFF16292  EFF2              mov.l   r15, r2
  FFF16294  39DB11            bsr.w   sub_FFF1746F  ; XREF OUT: 0xFFF1746F:sub_FFF1746F
  FFF16297  EF02              mov.l   sp, r2
  FFF16299  EF13              mov.l   r1, r3
  FFF1629B  EF71              mov.l   r7, r1
  FFF1629D  7F8F              smovf
  FFF1629F  2E4A              bra.b   loc_FFF162E9  ; XREF OUT: 0xFFF162E9:loc_FFF162E9
loc_FFF162A1:
  ; XREF IN: 0xFFF16251(Code_Near_Jump)
  FFF162A1  6115              cmp     #1, r5
  FFF162A3  2151              bne.b   loc_FFF162F4  ; XREF OUT: 0xFFF162F4:loc_FFF162F4
  FFF162A5  3962FF            bsr.w   sub_FFF16207  ; XREF OUT: 0xFFF16207:sub_FFF16207
  FFF162A8  FDA11F            shar    #1, r1, r15
  FFF162AB  FB421CE5F7FF      mov.l   #unk_FFF7E51C, r4  ; XREF OUT: 0xFFF7E51C:unk_FFF7E51C
  FFF162B1  FDC4F5            shll    #4, r15, r5
  FFF162B4  FEC543            movu.b  [r5, r4], r3
  FFF162B7  6123              cmp     #2, r3
  FFF162B9  293B              blt.b   loc_FFF162F4  ; XREF OUT: 0xFFF162F4:loc_FFF162F4
  FFF162BB  598508            movu.b  8[r8], r5
  FFF162BE  6105              cmp     #0, r5
  FFF162C0  1D                bne.s   loc_FFF162C5  ; XREF OUT: 0xFFF162C5:loc_FFF162C5
  FFF162C1  F9850500          mov.w   #0, 0Ah[r8]
loc_FFF162C5:
  ; XREF IN: 0xFFF162C0(Code_Near_Jump)
  FFF162C5  5D8205            movu.w  0Ah[r8], r2
  FFF162C8  6013              sub     #1, r3
  FFF162CA  6212              add     #1, r2
  FFF162CC  D78205            mov.w   r2, 0Ah[r8]
  FFF162CF  5F22              movu.w  r2, r2
  FFF162D1  4732              cmp     r3, r2
  FFF162D3  2B07              ble.b   loc_FFF162DA  ; XREF OUT: 0xFFF162DA:loc_FFF162DA
  FFF162D5  6602              mov.l   #0, r2
  FFF162D7  D78205            mov.w   r2, 0Ah[r8]
loc_FFF162DA:
  ; XREF IN: 0xFFF162D3(Code_Near_Jump)
  FFF162DA  EF03              mov.l   sp, r3
  FFF162DC  5BF1              movu.b  r15, r1
  FFF162DE  399111            bsr.w   sub_FFF1746F  ; XREF OUT: 0xFFF1746F:sub_FFF1746F
  FFF162E1  EF02              mov.l   sp, r2
  FFF162E3  EF13              mov.l   r1, r3
  FFF162E5  EF71              mov.l   r7, r1
  FFF162E7  7F8F              smovf
loc_FFF162E9:
  ; XREF IN: 0xFFF1629F(Code_Near_Jump)
  FFF162E9  5D8505            movu.w  0Ah[r8], r5
  FFF162EC  6606              mov.l   #0, r6
  FFF162EE  6105              cmp     #0, r5
  FFF162F0  FCD18108          scne.b  8[r8]
loc_FFF162F4:
  ; XREF IN: 0xFFF16269(Code_Near_Jump), 0xFFF162A3(Code_Near_Jump), 0xFFF162B9(Code_Near_Jump)
  FFF162F4  EF61              mov.l   r6, r1
  FFF162F6  3F6804            rtsd    #10h, r6-r8
