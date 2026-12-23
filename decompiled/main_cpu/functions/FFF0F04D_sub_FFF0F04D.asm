; ============================================================================
; Function: sub_FFF0F04D
; Address:  0xFFF0F04D - 0xFFF0F0B0 (size=99 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F159 (sub_FFF0F141) [Code_Near_Jump]
; ============================================================================

sub_FFF0F04D:
  ; XREF IN: 0xFFF0F159(Code_Near_Jump)
  FFF0F04D  6040              sub     #4, sp
  FFF0F04F  FB22F88C0000      mov.l   #byte_8CF8, r2  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0F055  B123              movu.b  4[r2], r3
  FFF0F057  B0AD              movu.b  3[r2], r5
  FFF0F059  80A9              mov.b   r1, 3[r2]
  FFF0F05B  6103              cmp     #0, r3
  FFF0F05D  2114              bne.b   loc_FFF0F071  ; XREF OUT: 0xFFF0F071:loc_FFF0F071
  FFF0F05F  6105              cmp     #0, r5
  FFF0F061  204D              beq.b   loc_FFF0F0AE  ; XREF OUT: 0xFFF0F0AE:loc_FFF0F0AE
  FFF0F063  5B11              movu.b  r1, r1
  FFF0F065  6101              cmp     #0, r1
  FFF0F067  2147              bne.b   loc_FFF0F0AE  ; XREF OUT: 0xFFF0F0AE:loc_FFF0F0AE
  FFF0F069  3C2221            mov.b   #21h, 2[r2] ; '!'
  FFF0F06C  3C2401            mov.b   #1, 4[r2]
  FFF0F06F  6701              rtsd    #1
loc_FFF0F071:
  ; XREF IN: 0xFFF0F05D(Code_Near_Jump)
  FFF0F071  B0A5              movu.b  2[r2], r5
  FFF0F073  6015              sub     #1, r5
  FFF0F075  80A5              mov.b   r5, 2[r2]
  FFF0F077  5B55              movu.b  r5, r5
  FFF0F079  6105              cmp     #0, r5
  FFF0F07B  2133              bne.b   loc_FFF0F0AE  ; XREF OUT: 0xFFF0F0AE:loc_FFF0F0AE
  FFF0F07D  3C2216            mov.b   #16h, 2[r2]
  FFF0F080  6153              cmp     #5, r3
  FFF0F082  2A16              bgt.b   loc_FFF0F098  ; XREF OUT: 0xFFF0F098:loc_FFF0F098
  FFF0F084  C12005            mov.b   5[r2], 4+var_4[sp]
  FFF0F087  7C01              btst    #0, r1
  FFF0F089  FCF402            bmgeu   #5, [sp].b
  FFF0F08C  5805              movu.b  4+var_4[sp], r5
  FFF0F08E  6213              add     #1, r3
  FFF0F090  6815              shlr    #1, r5
  FFF0F092  812D              mov.b   r5, 5[r2]
  FFF0F094  8123              mov.b   r3, 4[r2]
  FFF0F096  6701              rtsd    #1
loc_FFF0F098:
  ; XREF IN: 0xFFF0F082(Code_Near_Jump)
  FFF0F098  FB52F88C0000      mov.l   #byte_8CF8, r5  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0F09E  7C01              btst    #0, r1
  FFF0F0A0  FCF95307          bmltu   #6, 7[r5].b
  FFF0F0A4  F15707            bset    #7, 7[r5].b
  FFF0F0A7  C5220506          mov.b   5[r2], 6[r2]
  FFF0F0AB  3C2400            mov.b   #0, 4[r2]
loc_FFF0F0AE:
  ; XREF IN: 0xFFF0F061(Code_Near_Jump), 0xFFF0F067(Code_Near_Jump), 0xFFF0F07B(Code_Near_Jump)
  FFF0F0AE  6701              rtsd    #1
