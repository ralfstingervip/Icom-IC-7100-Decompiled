; ============================================================================
; Function: sub_FFF6B22F
; Address:  0xFFF6B22F - 0xFFF6B32D (size=278 bytes, chunks=2)
; Callers (5):
;   <- 0xFFF3B139 (sub_FFF3B12E) [Code_Near_Call]
;   <- 0xFFF3B16F (sub_FFF3B164) [Code_Near_Call]
;   <- 0xFFF3B208 (sub_FFF3B1FD) [Code_Near_Call]
;   <- 0xFFF3B257 (sub_FFF3B24C) [Code_Near_Call]
;   <- 0xFFF3B270 (sub_FFF3B265) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF6B42E (sub_FFF6B42E) [Code_Near_Call]
;   -> 0xFFF6B465 (sub_FFF6B465) [Code_Near_Call]
;   -> 0xFFF6B488 (sub_FFF6B488) [Code_Near_Call]
;   -> 0xFFF6B5B4 (sub_FFF6B5B4) [Code_Near_Call]
;   -> 0xFFF6B793 (sub_FFF6B793) [Code_Near_Jump]
;   -> 0xFFF6BAF9 (sub_FFF6BAF9) [Code_Near_Jump]
; Strings referenced (3):
;   0xFFF9F2A4: 'C:\\IC-7100'
;   0xFFF9F2AF: 'Setting'
;   0xFFF9F293: 'C:\\IC-7100\\Voice'
; ============================================================================

; --- Chunk 0xFFF6B22F..0xFFF6B32D ---
sub_FFF6B22F:
  ; XREF IN: 0xFFF3B139(Code_Near_Call), 0xFFF3B16F(Code_Near_Call), 0xFFF3B208(Code_Near_Call), 0xFFF3B257(Code_Near_Call), 0xFFF3B270(Code_Near_Call)
  FFF6B22F  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6B235  B94D              movu.w  0Ah[r4], r5
  FFF6B237  755572            cmp     #72h, r5 ; 'r'
  FFF6B23A  2027              beq.b   loc_FFF6B261  ; XREF OUT: 0xFFF6B261:loc_FFF6B261
  FFF6B23C  755573            cmp     #73h, r5 ; 's'
  FFF6B23F  2022              beq.b   loc_FFF6B261  ; XREF OUT: 0xFFF6B261:loc_FFF6B261
  FFF6B241  755574            cmp     #74h, r5 ; 't'
  FFF6B244  207C              beq.b   loc_FFF6B2C0  ; XREF OUT: 0xFFF6B2C0:loc_FFF6B2C0
  FFF6B246  755575            cmp     #75h, r5 ; 'u'
  FFF6B249  3A9200            beq.w   loc_FFF6B2DB  ; XREF OUT: 0xFFF6B2DB:loc_FFF6B2DB
  FFF6B24C  755534            cmp     #34h, r5 ; '4'
  FFF6B24F  3A9F00            beq.w   loc_FFF6B2EE  ; XREF OUT: 0xFFF6B2EE:loc_FFF6B2EE
  FFF6B252  755535            cmp     #35h, r5 ; '5'
  FFF6B255  3AAC00            beq.w   loc_FFF6B301  ; XREF OUT: 0xFFF6B301:loc_FFF6B301
  FFF6B258  755576            cmp     #76h, r5 ; 'v'
  FFF6B25B  3ACE00            beq.w   loc_FFF6B329  ; XREF OUT: 0xFFF6B329:loc_FFF6B329
  FFF6B25E  38CE00            bra.w   loc_FFF6B32C  ; XREF OUT: 0xFFF6B32C:loc_FFF6B32C
loc_FFF6B261:
  ; XREF IN: 0xFFF6B23A(Code_Near_Jump), 0xFFF6B23F(Code_Near_Jump)
  FFF6B261  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF6B267  F84500            mov.w   #0, [r4]
  FFF6B26A  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6B270  F846FF            mov.l   #-1, [r4]
  FFF6B273  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B279  3E4100            mov.l   #0, 4[r4]
  FFF6B27C  FB128D220000      mov.l   #byte_228D, r1  ; XREF OUT: 0x0000228D:byte_228D
  FFF6B282  754314            mov.l   #14h, r3
  FFF6B285  6602              mov.l   #0, r2
  FFF6B287  7F88              sstr.b
  FFF6B289  FB128D220000      mov.l   #byte_228D, r1  ; XREF OUT: 0x0000228D:byte_228D
  FFF6B28F  FB22A4F2F9FF      mov.l   #aCIc7100, r2; "C:\\IC-7100"  ; XREF OUT: 0xFFF9F2A4:aCIc7100
  FFF6B295  66B3              mov.l   #0Bh, r3
  FFF6B297  7F87              smovu
  FFF6B299  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6B29F  754315            mov.l   #15h, r3
  FFF6B2A2  6602              mov.l   #0, r2
  FFF6B2A4  7F88              sstr.b
  FFF6B2A6  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6B2AC  FB22AFF2F9FF      mov.l   #aSetting, r2; "Setting"  ; XREF OUT: 0xFFF9F2AF:aSetting
  FFF6B2B2  6683              mov.l   #8, r3
  FFF6B2B4  7F87              smovu
  FFF6B2B6  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B2BC  F8442E            mov.b   #2Eh, [r4] ; '.'
  FFF6B2BF  02                rts
loc_FFF6B2C0:
  ; XREF IN: 0xFFF6B244(Code_Near_Jump)
  FFF6B2C0  6605              mov.l   #0, r5
  FFF6B2C2  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF6B2C8  D345              mov.w   r5, [r4]
  FFF6B2CA  FB42C08A0000      mov.l   #byte_8AC0, r4  ; XREF OUT: 0x00008AC0:byte_8AC0
  FFF6B2D0  C345              mov.b   r5, [r4]
  FFF6B2D2  FB42C48A0000      mov.l   #byte_8AC4, r4  ; XREF OUT: 0x00008AC4:byte_8AC4
  FFF6B2D8  C345              mov.b   r5, [r4]
  FFF6B2DA  02                rts
loc_FFF6B2DB:
  ; XREF IN: 0xFFF6B249(Code_Near_Jump)
  FFF6B2DB  6605              mov.l   #0, r5
  FFF6B2DD  FB42C18A0000      mov.l   #byte_8AC1, r4  ; XREF OUT: 0x00008AC1:byte_8AC1
  FFF6B2E3  C345              mov.b   r5, [r4]
  FFF6B2E5  FB42C28A0000      mov.l   #byte_8AC2, r4  ; XREF OUT: 0x00008AC2:byte_8AC2
  FFF6B2EB  C345              mov.b   r5, [r4]
  FFF6B2ED  02                rts
loc_FFF6B2EE:
  ; XREF IN: 0xFFF6B24F(Code_Near_Jump)
  FFF6B2EE  FB1293F2F9FF      mov.l   #aCIc7100Voice, r1; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9F293:aCIc7100Voice
  FFF6B2F4  393A01            bsr.w   sub_FFF6B42E  ; XREF OUT: 0xFFF6B42E:sub_FFF6B42E
  FFF6B2F7  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B2FD  F8442B            mov.b   #2Bh, [r4] ; '+'
  FFF6B300  02                rts
loc_FFF6B301:
  ; XREF IN: 0xFFF6B255(Code_Near_Jump)
  FFF6B301  396401            bsr.w   sub_FFF6B465  ; XREF OUT: 0xFFF6B465:sub_FFF6B465
  FFF6B304  398401            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF6B307  EF15              mov.l   r1, r5
  FFF6B309  FD748504          div     #4, r5
  FFF6B30D  6345              mul     #4, r5
  FFF6B30F  4351              sub     r5, r1
  FFF6B311  5B15              movu.b  r1, r5
  FFF6B313  FB423A150100      mov.l   #byte_1153A, r4  ; XREF OUT: 0x0001153A:byte_1153A
  FFF6B319  75151E            mul     #1Eh, r5
  FFF6B31C  FF2145            add     r4, r5, r1
  FFF6B31F  B512              movu.b  14h[r1], r2
  FFF6B321  399302            bsr.w   sub_FFF6B5B4  ; XREF OUT: 0xFFF6B5B4:sub_FFF6B5B4
  FFF6B324  6601              mov.l   #0, r1
  FFF6B326  386D04            bra.w   sub_FFF6B793  ; XREF OUT: 0xFFF6B793:sub_FFF6B793
loc_FFF6B329:
  ; XREF IN: 0xFFF6B25B(Code_Near_Jump)
  FFF6B329  380908            bra.w   loc_FFF6BB32  ; XREF OUT: 0xFFF6BB32:loc_FFF6BB32
loc_FFF6B32C:
  ; XREF IN: 0xFFF6B25E(Code_Near_Jump)
  FFF6B32C  02                rts
; --- Chunk 0xFFF6BB32..0xFFF6BB4A ---
loc_FFF6BB32:
  ; XREF IN: 0xFFF6B329(Code_Near_Jump)
  FFF6BB32  6605              mov.l   #0, r5
  FFF6BB34  FB4250250000      mov.l   #byte_2550, r4  ; XREF OUT: 0x00002550:byte_2550
  FFF6BB3A  E345              mov.l   r5, [r4]
  FFF6BB3C  A04D              mov.l   r5, 4[r4]
  FFF6BB3E  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6BB44  F25ED402          bclr    #6, 2D4h[r5].b
  FFF6BB48  2EB1              bra.b   sub_FFF6BAF9  ; XREF OUT: 0xFFF6BAF9:sub_FFF6BAF9
