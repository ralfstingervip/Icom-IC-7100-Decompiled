; ============================================================================
; Function: sub_FFF3BF6F
; Address:  0xFFF3BF6F - 0xFFF3C09E (size=303 bytes, chunks=1)
; Callers (115):
;   <- 0xFFF09113 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF094D4 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF094F2 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09542 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09559 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF098F6 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0BD27 (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0E434 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0F27B (sub_FFF0F26C) [Code_Near_Call]
;   <- 0xFFF0F282 (sub_FFF0F282) [Code_Near_Call]
;   <- 0xFFF0F2F7 (sub_FFF0F289) [Code_Near_Call]
;   <- 0xFFF107AB (sub_FFF1078A) [Code_Near_Call]
;   <- 0xFFF156CF (sub_FFF156B8) [Code_Near_Call]
;   <- 0xFFF156DF (sub_FFF156DF) [Code_Near_Jump]
;   <- 0xFFF1697A (sub_FFF16962) [Code_Near_Call]
;   <- 0xFFF169F3 (sub_FFF16962) [Code_Near_Call]
;   <- 0xFFF1F0D8 (sub_FFF1F0CD) [Code_Near_Call]
;   <- 0xFFF1F27A (sub_FFF1F26E) [Code_Near_Call]
;   <- 0xFFF1F431 (sub_FFF1F426) [Code_Near_Call]
;   <- 0xFFF1F4C0 (sub_FFF1F4C0) [Code_Near_Call]
;   <- 0xFFF1F519 (sub_FFF1F4C7) [Code_Near_Call]
;   <- 0xFFF1F5A7 (sub_FFF1F4C7) [Code_Near_Call]
;   <- 0xFFF1F758 (sub_FFF1F737) [Code_Near_Call]
;   <- 0xFFF1F7FD (sub_FFF1F7FD) [Code_Near_Call]
;   <- 0xFFF1FEBB (sub_FFF1FEBB) [Code_Near_Call]
;   <- 0xFFF20056 (sub_FFF20046) [Code_Near_Call]
;   <- 0xFFF200FA (sub_FFF200F0) [Code_Near_Call]
;   <- 0xFFF2013B (sub_FFF20138) [Code_Near_Call]
;   <- 0xFFF20703 (sub_FFF206F8) [Code_Near_Call]
;   <- 0xFFF20A03 (sub_FFF209F8) [Code_Near_Call]
;   <- 0xFFF20BBB (sub_FFF20BAB) [Code_Near_Call]
;   <- 0xFFF20C8F (sub_FFF20C84) [Code_Near_Call]
;   <- 0xFFF20E48 (sub_FFF20E3D) [Code_Near_Call]
;   <- 0xFFF20ED3 (sub_FFF20EC8) [Code_Near_Call]
;   <- 0xFFF216E3 (sub_FFF216C7) [Code_Near_Call]
;   <- 0xFFF21AF6 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF2228D (sub_FFF22277) [Code_Near_Call]
;   <- 0xFFF226F5 (sub_FFF226EA) [Code_Near_Jump]
;   <- 0xFFF233EB (sub_FFF233E4) [Code_Near_Call]
;   <- 0xFFF2340A (sub_FFF2340A) [Code_Near_Call]
;   <- 0xFFF239DF (sub_FFF239AC) [Code_Near_Call]
;   <- 0xFFF2C2C6 (sub_FFF2C291) [Code_Near_Jump]
;   <- 0xFFF2C465 (sub_FFF2C44B) [Code_Near_Jump]
;   <- 0xFFF2C486 (sub_FFF2C44B) [Code_Near_Call]
;   <- 0xFFF2C746 (sub_FFF2C73D) [Code_Near_Jump]
;   <- 0xFFF2C886 (sub_FFF2C291) [Code_Near_Jump]
;   <- 0xFFF2CA32 (sub_FFF2CA1E) [Code_Near_Call]
;   <- 0xFFF34137 (sub_FFF34127) [Code_Near_Jump]
;   <- 0xFFF341B8 (sub_FFF341A0) [Code_Near_Jump]
;   <- 0xFFF341E2 (sub_FFF341BC) [Code_Near_Call]
;   ... (65 more callers)
; Callees (17):
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF6B32D (sub_FFF6B32D) [Code_Near_Call]
;   -> 0xFFF287BA (sub_FFF287BA) [Code_Near_Call]
;   -> 0xFFF6B1BC (sub_FFF6B1BC) [Code_Near_Call]
;   -> 0xFFF22661 (sub_FFF22661) [Code_Near_Call]
;   -> 0xFFF53E55 (sub_FFF53E55) [Code_Near_Call]
;   -> 0xFFF513C1 (sub_FFF513C1) [Code_Near_Call]
;   -> 0xFFF3BE10 (sub_FFF3BE10) [Code_Near_Call]
;   -> 0xFFF4FED7 (sub_FFF4FED7) [Code_Near_Call]
;   -> 0xFFF4C675 (sub_FFF4C675) [Code_Near_Call]
;   -> 0xFFF4C660 (sub_FFF4C660) [Code_Near_Call]
;   -> 0xFFF54CBF (sub_FFF54CBF) [Code_Near_Call]
;   -> 0xFFF5666E (sub_FFF5666E) [Code_Near_Call]
;   -> 0xFFF50A3E (sub_FFF50A3E) [Code_Near_Call]
;   -> 0xFFF53630 (sub_FFF53630) [Code_Near_Call]
;   -> 0xFFF55051 (sub_FFF55051) [Code_Near_Call]
;   -> 0xFFF3C13B (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF3BF6F:
  ; XREF IN: 0xFFF09113(Code_Near_Call), 0xFFF094D4(Code_Near_Call), 0xFFF094F2(Code_Near_Call), 0xFFF09542(Code_Near_Call), 0xFFF09559(Code_Near_Call), 0xFFF098F6(Code_Near_Call), 0xFFF0BD27(Code_Near_Call), 0xFFF0E434(Code_Near_Call), ... (+107)
  FFF3BF6F  6E67              pushm   r6-r7
  FFF3BF71  FB72D9C00000      mov.l   #byte_C0D9, r7  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF3BF77  5C74              movu.w  [r7], r4
  FFF3BF79  755424            cmp     #24h, r4 ; '$'
  FFF3BF7C  2B68              ble.b   loc_FFF3BFE4  ; XREF OUT: 0xFFF3BFE4:loc_FFF3BFE4
  FFF3BF7E  B6FD              movu.b  1Bh[r7], r5
  FFF3BF80  FB42E0C00000      mov.l   #byte_C0E0, r4  ; XREF OUT: 0x0000C0E0:byte_C0E0
  FFF3BF86  6015              sub     #1, r5
  FFF3BF88  5B55              movu.b  r5, r5
  FFF3BF8A  86FD              mov.b   r5, 1Bh[r7]
  FFF3BF8C  FED546            movu.w  [r5, r4], r6
  FFF3BF8F  6105              cmp     #0, r5
  FFF3BF91  2169              bne.b   loc_FFF3BFFA  ; XREF OUT: 0xFFF3BFFA:loc_FFF3BFFA
  FFF3BF93  0535AEFF          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF3BF97  6101              cmp     #0, r1
  FFF3BF99  2024              beq.b   loc_FFF3BFBD  ; XREF OUT: 0xFFF3BFBD:loc_FFF3BFBD
  FFF3BF9B  FB3282B90000      mov.l   #byte_B982, r3  ; XREF OUT: 0x0000B982:byte_B982
  FFF3BFA1  BC7D              movu.w  22h[r7], r5
  FFF3BFA3  5A34B105          movu.b  5B1h[r3], r4
  FFF3BFA7  D5770F0E          mov.w   1Eh[r7], 1Ch[r7]
  FFF3BFAB  9475              mov.w   r5, 20h[r7]
  FFF3BFAD  6104              cmp     #0, r4
  FFF3BFAF  210C              bne.b   loc_FFF3BFBB  ; XREF OUT: 0xFFF3BFBB:loc_FFF3BFBB
  FFF3BFB1  0517AEFF          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF3BFB5  6121              cmp     #2, r1
  FFF3BFB7  1E                bne.s   loc_FFF3BFBD  ; XREF OUT: 0xFFF3BFBD:loc_FFF3BFBD
  FFF3BFB8  BBFE              movu.w  1Eh[r7], r6
  FFF3BFBA  0B                bra.s   loc_FFF3BFBD  ; XREF OUT: 0xFFF3BFBD:loc_FFF3BFBD
loc_FFF3BFBB:
  ; XREF IN: 0xFFF3BFAF(Code_Near_Jump)
  FFF3BFBB  EF56              mov.l   r5, r6
loc_FFF3BFBD:
  ; XREF IN: 0xFFF3BF99(Code_Near_Jump), 0xFFF3BFB7(Code_Near_Jump), 0xFFF3BFBA(Code_Near_Jump)
  FFF3BFBD  5F66              movu.w  r6, r6
  FFF3BFBF  EF64              mov.l   r6, r4
  FFF3BFC1  FB52D45EF8FF      mov.l   #off_FFF85ED4, r5  ; XREF OUT: 0xFFF85ED4:off_FFF85ED4
  FFF3BFC7  751418            mul     #18h, r4
  FFF3BFCA  4B45              add     r4, r5
  FFF3BFCC  5C54              movu.w  [r5], r4
  FFF3BFCE  7704FFFF00        cmp     #0FFFFh, r4
  FFF3BFD3  1B                bne.s   loc_FFF3BFD6  ; XREF OUT: 0xFFF3BFD6:loc_FFF3BFD6
  FFF3BFD4  B87E              movu.w  2[r7], r6
loc_FFF3BFD6:
  ; XREF IN: 0xFFF3BFD3(Code_Near_Jump)
  FFF3BFD6  0557F302          bsr.a   sub_FFF6B32D  ; XREF OUT: 0xFFF6B32D:sub_FFF6B32D
  FFF3BFDA  EF61              mov.l   r6, r1
  FFF3BFDC  05DEC7FE          bsr.a   sub_FFF287BA  ; XREF OUT: 0xFFF287BA:sub_FFF287BA
  FFF3BFE0  5C74              movu.w  [r7], r4
  FFF3BFE2  2E14              bra.b   loc_FFF3BFF6  ; XREF OUT: 0xFFF3BFF6:loc_FFF3BFF6
loc_FFF3BFE4:
  ; XREF IN: 0xFFF3BF7C(Code_Near_Jump)
  FFF3BFE4  FB32A8360000      mov.l   #byte_36A8, r3  ; XREF OUT: 0x000036A8:byte_36A8
  FFF3BFEA  B83D              movu.w  2[r3], r5
  FFF3BFEC  EF56              mov.l   r5, r6
  FFF3BFEE  7705FFFF00        cmp     #0FFFFh, r5
  FFF3BFF3  1B                bne.s   loc_FFF3BFF6  ; XREF OUT: 0xFFF3BFF6:loc_FFF3BFF6
  FFF3BFF4  B87E              movu.w  2[r7], r6
loc_FFF3BFF6:
  ; XREF IN: 0xFFF3BFE2(Code_Near_Jump), 0xFFF3BFF3(Code_Near_Jump)
  FFF3BFF6  6174              cmp     #7, r4
  FFF3BFF8  2015              beq.b   loc_FFF3C00D  ; XREF OUT: 0xFFF3C00D:loc_FFF3C00D
loc_FFF3BFFA:
  ; XREF IN: 0xFFF3BF91(Code_Near_Jump)
  FFF3BFFA  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF3C000  5845              movu.b  [r4], r5
  FFF3C002  6135              cmp     #3, r5
  FFF3C004  14                beq.s   loc_FFF3C008  ; XREF OUT: 0xFFF3C008:loc_FFF3C008
  FFF3C005  6145              cmp     #4, r5
  FFF3C007  1A                bne.s   loc_FFF3C011  ; XREF OUT: 0xFFF3C011:loc_FFF3C011
loc_FFF3C008:
  ; XREF IN: 0xFFF3C004(Code_Near_Jump)
  FFF3C008  05B4F102          bsr.a   sub_FFF6B1BC  ; XREF OUT: 0xFFF6B1BC:sub_FFF6B1BC
  FFF3C00C  0D                bra.s   loc_FFF3C011  ; XREF OUT: 0xFFF3C011:loc_FFF3C011
loc_FFF3C00D:
  ; XREF IN: 0xFFF3BFF8(Code_Near_Jump)
  FFF3C00D  055466FE          bsr.a   sub_FFF22661  ; XREF OUT: 0xFFF22661:sub_FFF22661
loc_FFF3C011:
  ; XREF IN: 0xFFF3C007(Code_Near_Jump), 0xFFF3C00C(Code_Near_Jump)
  FFF3C011  5C71              movu.w  [r7], r1
  FFF3C013  05427E01          bsr.a   sub_FFF53E55  ; XREF OUT: 0xFFF53E55:sub_FFF53E55
  FFF3C017  6101              cmp     #0, r1
  FFF3C019  200C              beq.b   loc_FFF3C025  ; XREF OUT: 0xFFF3C025:loc_FFF3C025
  FFF3C01B  5F61              movu.w  r6, r1
  FFF3C01D  05387E01          bsr.a   sub_FFF53E55  ; XREF OUT: 0xFFF53E55:sub_FFF53E55
  FFF3C021  6101              cmp     #0, r1
  FFF3C023  206A              beq.b   loc_FFF3C08D  ; XREF OUT: 0xFFF3C08D:loc_FFF3C08D
loc_FFF3C025:
  ; XREF IN: 0xFFF3C019(Code_Near_Jump)
  FFF3C025  5C71              movu.w  [r7], r1
  FFF3C027  059A5301          bsr.a   sub_FFF513C1  ; XREF OUT: 0xFFF513C1:sub_FFF513C1
  FFF3C02B  6101              cmp     #0, r1
  FFF3C02D  200C              beq.b   loc_FFF3C039  ; XREF OUT: 0xFFF3C039:loc_FFF3C039
  FFF3C02F  5F61              movu.w  r6, r1
  FFF3C031  05905301          bsr.a   sub_FFF513C1  ; XREF OUT: 0xFFF513C1:sub_FFF513C1
  FFF3C035  6101              cmp     #0, r1
  FFF3C037  2051              beq.b   loc_FFF3C088  ; XREF OUT: 0xFFF3C088:loc_FFF3C088
loc_FFF3C039:
  ; XREF IN: 0xFFF3C02D(Code_Near_Jump)
  FFF3C039  5C71              movu.w  [r7], r1
  FFF3C03B  39D5FD            bsr.w   sub_FFF3BE10  ; XREF OUT: 0xFFF3BE10:sub_FFF3BE10
  FFF3C03E  6101              cmp     #0, r1
  FFF3C040  2143              bne.b   loc_FFF3C083  ; XREF OUT: 0xFFF3C083:loc_FFF3C083
  FFF3C042  5C75              movu.w  [r7], r5
  FFF3C044  75558C            cmp     #-74h, r5
  FFF3C047  2034              beq.b   loc_FFF3C07B  ; XREF OUT: 0xFFF3C07B:loc_FFF3C07B
  FFF3C049  755597            cmp     #-69h, r5
  FFF3C04C  2029              beq.b   loc_FFF3C075  ; XREF OUT: 0xFFF3C075:loc_FFF3C075
  FFF3C04E  75559C            cmp     #-64h, r5
  FFF3C051  2024              beq.b   loc_FFF3C075  ; XREF OUT: 0xFFF3C075:loc_FFF3C075
  FFF3C053  75559E            cmp     #-62h, r5
  FFF3C056  2019              beq.b   loc_FFF3C06F  ; XREF OUT: 0xFFF3C06F:loc_FFF3C06F
  FFF3C058  755557            cmp     #57h, r5 ; 'W'
  FFF3C05B  200E              beq.b   loc_FFF3C069  ; XREF OUT: 0xFFF3C069:loc_FFF3C069
  FFF3C05D  755577            cmp     #77h, r5 ; 'w'
  FFF3C060  201B              beq.b   loc_FFF3C07B  ; XREF OUT: 0xFFF3C07B:loc_FFF3C07B
  FFF3C062  755578            cmp     #78h, r5 ; 'x'
  FFF3C065  2016              beq.b   loc_FFF3C07B  ; XREF OUT: 0xFFF3C07B:loc_FFF3C07B
  FFF3C067  2E2A              bra.b   loc_FFF3C091  ; XREF OUT: 0xFFF3C091:loc_FFF3C091
loc_FFF3C069:
  ; XREF IN: 0xFFF3C05B(Code_Near_Jump)
  FFF3C069  056E3E01          bsr.a   sub_FFF4FED7  ; XREF OUT: 0xFFF4FED7:sub_FFF4FED7
  FFF3C06D  2E24              bra.b   loc_FFF3C091  ; XREF OUT: 0xFFF3C091:loc_FFF3C091
loc_FFF3C06F:
  ; XREF IN: 0xFFF3C056(Code_Near_Jump)
  FFF3C06F  05060601          bsr.a   sub_FFF4C675  ; XREF OUT: 0xFFF4C675:sub_FFF4C675
  FFF3C073  2E1E              bra.b   loc_FFF3C091  ; XREF OUT: 0xFFF3C091:loc_FFF3C091
loc_FFF3C075:
  ; XREF IN: 0xFFF3C04C(Code_Near_Jump), 0xFFF3C051(Code_Near_Jump)
  FFF3C075  05EB0501          bsr.a   sub_FFF4C660  ; XREF OUT: 0xFFF4C660:sub_FFF4C660
  FFF3C079  2E18              bra.b   loc_FFF3C091  ; XREF OUT: 0xFFF3C091:loc_FFF3C091
loc_FFF3C07B:
  ; XREF IN: 0xFFF3C047(Code_Near_Jump), 0xFFF3C060(Code_Near_Jump), 0xFFF3C065(Code_Near_Jump)
  FFF3C07B  6601              mov.l   #0, r1
  FFF3C07D  05428C01          bsr.a   sub_FFF54CBF  ; XREF OUT: 0xFFF54CBF:sub_FFF54CBF
  FFF3C081  2E10              bra.b   loc_FFF3C091  ; XREF OUT: 0xFFF3C091:loc_FFF3C091
loc_FFF3C083:
  ; XREF IN: 0xFFF3C040(Code_Near_Jump)
  FFF3C083  05EBA501          bsr.a   sub_FFF5666E  ; XREF OUT: 0xFFF5666E:sub_FFF5666E
  FFF3C087  0A                bra.s   loc_FFF3C091  ; XREF OUT: 0xFFF3C091:loc_FFF3C091
loc_FFF3C088:
  ; XREF IN: 0xFFF3C037(Code_Near_Jump)
  FFF3C088  05B64901          bsr.a   sub_FFF50A3E  ; XREF OUT: 0xFFF50A3E:sub_FFF50A3E
  FFF3C08C  0D                bra.s   loc_FFF3C091  ; XREF OUT: 0xFFF3C091:loc_FFF3C091
loc_FFF3C08D:
  ; XREF IN: 0xFFF3C023(Code_Near_Jump)
  FFF3C08D  05A37501          bsr.a   sub_FFF53630  ; XREF OUT: 0xFFF53630:sub_FFF53630
loc_FFF3C091:
  ; XREF IN: 0xFFF3C067(Code_Near_Jump), 0xFFF3C06D(Code_Near_Jump), 0xFFF3C073(Code_Near_Jump), 0xFFF3C079(Code_Near_Jump), 0xFFF3C081(Code_Near_Jump), 0xFFF3C087(Code_Near_Jump), 0xFFF3C08C(Code_Near_Jump)
  FFF3C091  05C08F01          bsr.a   sub_FFF55051  ; XREF OUT: 0xFFF55051:sub_FFF55051
  FFF3C095  6612              mov.l   #1, r2
  FFF3C097  5F61              movu.w  r6, r1
  FFF3C099  6F67              popm    r6-r7
  FFF3C09B  38A000            bra.w   loc_FFF3C13B  ; XREF OUT: 0xFFF3C13B:loc_FFF3C13B
