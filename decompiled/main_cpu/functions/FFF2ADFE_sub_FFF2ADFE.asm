; ============================================================================
; Function: sub_FFF2ADFE
; Address:  0xFFF2ADFE - 0xFFF2AE7B (size=125 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF2A936 (sub_FFF2A90F) [Code_Near_Call]
;   <- 0xFFF2AC05 (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF2AC95 (sub_FFF2AC55) [Code_Near_Call]
;   <- 0xFFF2ACD6 (sub_FFF2ACBA) [Code_Near_Call]
;   <- 0xFFF2AD11 (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2AD4D (sub_FFF2AD40) [Code_Near_Call]
;   <- 0xFFF2ADB9 (sub_FFF2AD84) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2B0F0 (sub_FFF2B0F0) [Code_Near_Call]
;   -> 0xFFF2B06D (sub_FFF2B06D) [Code_Near_Call]
;   -> 0xFFF2AF57 (sub_FFF2AF57) [Code_Near_Call]
;   -> 0xFFF2997A (sub_FFF2997A) [Code_Near_Call]
; ============================================================================

sub_FFF2ADFE:
  ; XREF IN: 0xFFF2A936(Code_Near_Call), 0xFFF2AC05(Code_Near_Call), 0xFFF2AC95(Code_Near_Call), 0xFFF2ACD6(Code_Near_Call), 0xFFF2AD11(Code_Near_Call), 0xFFF2AD4D(Code_Near_Call), 0xFFF2ADB9(Code_Near_Call)
  FFF2ADFE  7EA6              push.l  r6
  FFF2AE00  5B16              movu.b  r1, r6
  FFF2AE02  EF61              mov.l   r6, r1
  FFF2AE04  39EC02            bsr.w   sub_FFF2B0F0  ; XREF OUT: 0xFFF2B0F0:sub_FFF2B0F0
  FFF2AE07  FB424DD50000      mov.l   #byte_D54D, r4  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF2AE0D  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AE13  C045              mov.b   [r4], [r5]
  FFF2AE15  FB224ED50000      mov.l   #byte_D54E, r2  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF2AE1B  FB12BFD30000      mov.l   #byte_D3BF, r1  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF2AE21  754324            mov.l   #24h, r3 ; '$'
  FFF2AE24  7F8F              smovf
  FFF2AE26  EF61              mov.l   r6, r1
  FFF2AE28  394502            bsr.w   sub_FFF2B06D  ; XREF OUT: 0xFFF2B06D:sub_FFF2B06D
  FFF2AE2B  6101              cmp     #0, r1
  FFF2AE2D  2013              beq.b   loc_FFF2AE40  ; XREF OUT: 0xFFF2AE40:loc_FFF2AE40
  FFF2AE2F  FB2272D50000      mov.l   #byte_D572, r2  ; XREF OUT: 0x0000D572:byte_D572
  FFF2AE35  FB12E3D30000      mov.l   #byte_D3E3, r1  ; XREF OUT: 0x0000D3E3:byte_D3E3
  FFF2AE3B  754324            mov.l   #24h, r3 ; '$'
  FFF2AE3E  7F8F              smovf
loc_FFF2AE40:
  ; XREF IN: 0xFFF2AE2D(Code_Near_Jump)
  FFF2AE40  EF61              mov.l   r6, r1
  FFF2AE42  391501            bsr.w   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF2AE45  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AE4B  7C01              btst    #0, r1
  FFF2AE4D  FCFC52            bmgeu   #7, [r5].b
  FFF2AE50  F457              btst    #7, [r5].b
  FFF2AE52  2119              bne.b   loc_FFF2AE6B  ; XREF OUT: 0xFFF2AE6B:loc_FFF2AE6B
  FFF2AE54  FB12A3BD0000      mov.l   #byte_BDA3, r1  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF2AE5A  0520EBFF          bsr.a   sub_FFF2997A  ; XREF OUT: 0xFFF2997A:sub_FFF2997A
  FFF2AE5E  FB12AFBD0000      mov.l   #byte_BDAF, r1  ; XREF OUT: 0x0000BDAF:byte_BDAF
  FFF2AE64  0516EBFF          bsr.a   sub_FFF2997A  ; XREF OUT: 0xFFF2997A:sub_FFF2997A
  FFF2AE68  3F6601            rtsd    #4, r6-r6
loc_FFF2AE6B:
  ; XREF IN: 0xFFF2AE52(Code_Near_Jump)
  FFF2AE6B  FB52A3BD0000      mov.l   #byte_BDA3, r5  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF2AE71  F856FF            mov.l   #-1, [r5]
  FFF2AE74  F95603FF          mov.l   #-1, 0Ch[r5]
  FFF2AE78  3F6601            rtsd    #4, r6-r6
