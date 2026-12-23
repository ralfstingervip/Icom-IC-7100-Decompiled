; ============================================================================
; Function: sub_FFF54755
; Address:  0xFFF54755 - 0xFFF5484A (size=245 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5461F (sub_FFF545C5) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF54DE3 (sub_FFF54DE3) [Code_Near_Call]
;   -> 0xFFF54DEE (sub_FFF54DEE) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF5BCB1 (sub_FFF5BCB1) [Code_Near_Call]
;   -> 0xFFF5AFE0 (sub_FFF5AFE0) [Code_Near_Call]
; ============================================================================

sub_FFF54755:
  ; XREF IN: 0xFFF5461F(Code_Near_Call)
  FFF54755  7EA6              push.l  r6
  FFF54757  7100CC            add     #-34h, sp, sp
  FFF5475A  6603              mov.l   #0, r3
  FFF5475C  5B16              movu.b  r1, r6
  FFF5475E  EF01              mov.l   sp, r1
  FFF54760  EF32              mov.l   r3, r2
  FFF54762  05C11D00          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF54766  059115FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5476A  710104            add     #34h+var_30, sp, r1
  FFF5476D  EF62              mov.l   r6, r2
  FFF5476F  397406            bsr.w   sub_FFF54DE3  ; XREF OUT: 0xFFF54DE3:sub_FFF54DE3
  FFF54772  710110            add     #34h+var_24, sp, r1
  FFF54775  EF62              mov.l   r6, r2
  FFF54777  397706            bsr.w   sub_FFF54DEE  ; XREF OUT: 0xFFF54DEE:sub_FFF54DEE
  FFF5477A  059A15FE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF5477E  5805              movu.b  34h+var_34[sp], r5
  FFF54780  6135              cmp     #3, r5
  FFF54782  201E              beq.b   loc_FFF547A0  ; XREF OUT: 0xFFF547A0:loc_FFF547A0
  FFF54784  FB52880F0000      mov.l   #byte_F88, r5  ; XREF OUT: 0x00000F88:byte_F88
  FFF5478A  FB62800F0000      mov.l   #byte_F80, r6  ; XREF OUT: 0x00000F80:byte_F80
  FFF54790  F95602FF          mov.l   #-1, 8[r5]
  FFF54794  3C5CFF            mov.b   #-1, 0Ch[r5]
  FFF54797  F866FF            mov.l   #-1, [r6]
  FFF5479A  3C66FF            mov.b   #-1, 6[r6]
  FFF5479D  389D00            bra.w   loc_FFF5483A  ; XREF OUT: 0xFFF5483A:loc_FFF5483A
loc_FFF547A0:
  ; XREF IN: 0xFFF54782(Code_Near_Jump)
  FFF547A0  71021C            add     #34h+var_18, sp, r2
  FFF547A3  710128            add     #34h+var_C, sp, r1
  FFF547A6  050B7500          bsr.a   sub_FFF5BCB1  ; XREF OUT: 0xFFF5BCB1:sub_FFF5BCB1
  FFF547AA  6040              sub     #4, sp
  FFF547AC  FB62840F0000      mov.l   #byte_F84, r6  ; XREF OUT: 0x00000F84:byte_F84
  FFF547B2  F80400            mov.b   #0, 38h+var_38[sp]
  FFF547B5  7EA6              push.l  r6
  FFF547B7  FBF2860F0000      mov.l   #byte_F86, r15  ; XREF OUT: 0x00000F86:byte_F86
  FFF547BD  7EAF              push.l  r15
  FFF547BF  FB52800F0000      mov.l   #byte_F80, r5  ; XREF OUT: 0x00000F80:byte_F80
  FFF547C5  7EA5              push.l  r5
  FFF547C7  710420            add     #44h+var_24, sp, r4
  FFF547CA  710314            add     #44h+var_30, sp, r3
  FFF547CD  71022C            add     #44h+var_18, sp, r2
  FFF547D0  710138            add     #44h+var_C, sp, r1
  FFF547D3  050D6800          bsr.a   sub_FFF5AFE0  ; XREF OUT: 0xFFF5AFE0:sub_FFF5AFE0
  FFF547D7  62C0              add     #0Ch, sp
  FFF547D9  F80401            mov.b   #1, 38h+var_38[sp]
  FFF547DC  7EA6              push.l  r6
  FFF547DE  FBF2860F0000      mov.l   #byte_F86, r15  ; XREF OUT: 0x00000F86:byte_F86
  FFF547E4  7EAF              push.l  r15
  FFF547E6  FB52800F0000      mov.l   #byte_F80, r5  ; XREF OUT: 0x00000F80:byte_F80
  FFF547EC  7EA5              push.l  r5
  FFF547EE  710420            add     #44h+var_24, sp, r4
  FFF547F1  710314            add     #44h+var_30, sp, r3
  FFF547F4  71022C            add     #44h+var_18, sp, r2
  FFF547F7  710138            add     #44h+var_C, sp, r1
  FFF547FA  05E66700          bsr.a   sub_FFF5AFE0  ; XREF OUT: 0xFFF5AFE0:sub_FFF5AFE0
  FFF547FE  710010            add     #10h, sp, sp
  FFF54801  FB52880F0000      mov.l   #byte_F88, r5  ; XREF OUT: 0x00000F88:byte_F88
  FFF54807  FB62800F0000      mov.l   #byte_F80, r6  ; XREF OUT: 0x00000F80:byte_F80
  FFF5480D  E46502            mov.l   [r6], 8[r5]
  FFF54810  C565060C          mov.b   6[r6], 0Ch[r5]
  FFF54814  5805              movu.b  34h+var_34[sp], r5
  FFF54816  6135              cmp     #3, r5
  FFF54818  2122              bne.b   loc_FFF5483A  ; XREF OUT: 0xFFF5483A:loc_FFF5483A
  FFF5481A  05DD14FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5481E  FB427C0F0000      mov.l   #byte_F7C, r4  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54824  F443              btst    #3, [r4].b
  FFF54826  FCDB52            scgeu.l r5
  FFF54829  11                beq.s   loc_FFF54832  ; XREF OUT: 0xFFF54832:loc_FFF54832
  FFF5482A  F96910FFFF        mov.w   #-1, 20h[r6]
  FFF5482F  F046              bset    #6, [r4].b
  FFF54831  0D                bra.s   loc_FFF54836  ; XREF OUT: 0xFFF54836:loc_FFF54836
loc_FFF54832:
  ; XREF IN: 0xFFF54829(Code_Near_Jump)
  FFF54832  D5660210          mov.w   4[r6], 20h[r6]
loc_FFF54836:
  ; XREF IN: 0xFFF54831(Code_Near_Jump)
  FFF54836  05DE14FE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
loc_FFF5483A:
  ; XREF IN: 0xFFF5479D(Code_Near_Jump), 0xFFF54818(Code_Near_Jump)
  FFF5483A  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54840  F456              btst    #6, [r5].b
  FFF54842  FCDB52            scgeu.l r5
  FFF54845  EF51              mov.l   r5, r1
  FFF54847  3F660E            rtsd    #38h, r6-r6
