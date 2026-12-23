; ============================================================================
; Function: sub_FFF6A016
; Address:  0xFFF6A016 - 0xFFF6A105 (size=239 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A34F (sub_FFF6A2BA) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5DC0C (sub_FFF5DC0C) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF6BE08 (sub_FFF6BE08) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
;   -> 0xFFF5DF48 (sub_FFF5DF48) [Code_Near_Call]
;   -> 0xFFF68BD5 (sub_FFF68BD5) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CEF3: 'C:\\IC-7100\\VoiceTx\\voicetx1.wav'
; ============================================================================

sub_FFF6A016:
  ; XREF IN: 0xFFF6A34F(Code_Near_Call)
  FFF6A016  7EA6              push.l  r6
  FFF6A018  6040              sub     #4, sp
  FFF6A01A  FB62581C0100      mov.l   #byte_11C58, r6  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6A020  C361              mov.b   r1, [r6]
  FFF6A022  5B11              movu.b  r1, r1
  FFF6A024  755121            cmp     #21h, r1 ; '!'
  FFF6A027  2015              beq.b   loc_FFF6A03C  ; XREF OUT: 0xFFF6A03C:loc_FFF6A03C
  FFF6A029  755122            cmp     #22h, r1 ; '"'
  FFF6A02C  204A              beq.b   loc_FFF6A076  ; XREF OUT: 0xFFF6A076:loc_FFF6A076
  FFF6A02E  755123            cmp     #23h, r1 ; '#'
  FFF6A031  2060              beq.b   loc_FFF6A091  ; XREF OUT: 0xFFF6A091:loc_FFF6A091
  FFF6A033  755124            cmp     #24h, r1 ; '$'
  FFF6A036  3AAE00            beq.w   loc_FFF6A0E4  ; XREF OUT: 0xFFF6A0E4:loc_FFF6A0E4
  FFF6A039  38C700            bra.w   loc_FFF6A100  ; XREF OUT: 0xFFF6A100:loc_FFF6A100
loc_FFF6A03C:
  ; XREF IN: 0xFFF6A027(Code_Near_Jump)
  FFF6A03C  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6A042  B93D              movu.w  0Ah[r3], r5
  FFF6A044  755538            cmp     #38h, r5 ; '8'
  FFF6A047  200C              beq.b   loc_FFF6A053  ; XREF OUT: 0xFFF6A053:loc_FFF6A053
  FFF6A049  75553C            cmp     #3Ch, r5 ; '<'
  FFF6A04C  17                beq.s   loc_FFF6A053  ; XREF OUT: 0xFFF6A053:loc_FFF6A053
  FFF6A04D  F86400            mov.b   #0, [r6]
  FFF6A050  38B000            bra.w   loc_FFF6A100  ; XREF OUT: 0xFFF6A100:loc_FFF6A100
loc_FFF6A053:
  ; XREF IN: 0xFFF6A047(Code_Near_Jump), 0xFFF6A04C(Code_Near_Jump)
  FFF6A053  05762FFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6A057  6101              cmp     #0, r1
  FFF6A059  3AA700            beq.w   loc_FFF6A100  ; XREF OUT: 0xFFF6A100:loc_FFF6A100
  FFF6A05C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6A062  B94D              movu.w  0Ah[r4], r5
  FFF6A064  6641              mov.l   #4, r1
  FFF6A066  755538            cmp     #38h, r5 ; '8'
  FFF6A069  1B                bne.s   loc_FFF6A06C  ; XREF OUT: 0xFFF6A06C:loc_FFF6A06C
  FFF6A06A  6661              mov.l   #6, r1
loc_FFF6A06C:
  ; XREF IN: 0xFFF6A069(Code_Near_Jump)
  FFF6A06C  05A03BFF          bsr.a   sub_FFF5DC0C  ; XREF OUT: 0xFFF5DC0C:sub_FFF5DC0C
  FFF6A070  F86422            mov.b   #22h, [r6] ; '"'
  FFF6A073  388D00            bra.w   loc_FFF6A100  ; XREF OUT: 0xFFF6A100:loc_FFF6A100
loc_FFF6A076:
  ; XREF IN: 0xFFF6A02C(Code_Near_Jump)
  FFF6A076  EF01              mov.l   sp, r1
  FFF6A078  050542FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF6A07C  6101              cmp     #0, r1
  FFF6A07E  17                beq.s   loc_FFF6A085  ; XREF OUT: 0xFFF6A085:loc_FFF6A085
  FFF6A07F  7501FF            cmp     #-1, r1
  FFF6A082  3B7E00            bne.w   loc_FFF6A100  ; XREF OUT: 0xFFF6A100:loc_FFF6A100
loc_FFF6A085:
  ; XREF IN: 0xFFF6A07E(Code_Near_Jump)
  FFF6A085  39831D            bsr.w   sub_FFF6BE08  ; XREF OUT: 0xFFF6BE08:sub_FFF6BE08
  FFF6A088  F86400            mov.b   #0, [r6]
  FFF6A08B  05502FFF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6A08F  2E71              bra.b   loc_FFF6A100  ; XREF OUT: 0xFFF6A100:loc_FFF6A100
loc_FFF6A091:
  ; XREF IN: 0xFFF6A031(Code_Near_Jump)
  FFF6A091  05382FFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6A095  6101              cmp     #0, r1
  FFF6A097  2069              beq.b   loc_FFF6A100  ; XREF OUT: 0xFFF6A100:loc_FFF6A100
  FFF6A099  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6A09F  B93D              movu.w  0Ah[r3], r5
  FFF6A0A1  755538            cmp     #38h, r5 ; '8'
  FFF6A0A4  10                beq.s   loc_FFF6A0AC  ; XREF OUT: 0xFFF6A0AC:loc_FFF6A0AC
  FFF6A0A5  755537            cmp     #37h, r5 ; '7'
  FFF6A0A8  2014              beq.b   loc_FFF6A0BC  ; XREF OUT: 0xFFF6A0BC:loc_FFF6A0BC
  FFF6A0AA  2E25              bra.b   loc_FFF6A0CF  ; XREF OUT: 0xFFF6A0CF:loc_FFF6A0CF
loc_FFF6A0AC:
  ; XREF IN: 0xFFF6A0A4(Code_Near_Jump)
  FFF6A0AC  FB52461C0100      mov.l   #byte_11C46, r5  ; XREF OUT: 0x00011C46:byte_11C46
  FFF6A0B2  5854              movu.b  [r5], r4
  FFF6A0B4  FB12F3CEF9FF      mov.l   #aCIc7100Voicetx, r1; "C:\\IC-7100\\VoiceTx\\voicetx1.wav"  ; XREF OUT: 0xFFF9CEF3:aCIc7100Voicetx
  FFF6A0BA  2E10              bra.b   loc_FFF6A0CA  ; XREF OUT: 0xFFF6A0CA:loc_FFF6A0CA
loc_FFF6A0BC:
  ; XREF IN: 0xFFF6A0A8(Code_Near_Jump)
  FFF6A0BC  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF6A0C2  5C54              movu.w  [r5], r4
  FFF6A0C4  FB12F3CEF9FF      mov.l   #aCIc7100Voicetx, r1; "C:\\IC-7100\\VoiceTx\\voicetx1.wav"  ; XREF OUT: 0xFFF9CEF3:aCIc7100Voicetx
loc_FFF6A0CA:
  ; XREF IN: 0xFFF6A0BA(Code_Near_Jump)
  FFF6A0CA  6C54              shll    #5, r4
  FFF6A0CC  4B41              add     r4, r1
  FFF6A0CE  09                bra.s   loc_FFF6A0D7  ; XREF OUT: 0xFFF6A0D7:loc_FFF6A0D7
loc_FFF6A0CF:
  ; XREF IN: 0xFFF6A0AA(Code_Near_Jump)
  FFF6A0CF  FB426479F8FF      mov.l   #byte_FFF87964, r4; BE32 data -> 0xFFF9F264  ; XREF OUT: 0xFFF87964:byte_FFF87964
  FFF6A0D5  EC41              mov.l   [r4], r1
loc_FFF6A0D7:
  ; XREF IN: 0xFFF6A0CE(Code_Near_Jump)
  FFF6A0D7  6603              mov.l   #0, r3
  FFF6A0D9  EF32              mov.l   r3, r2
  FFF6A0DB  056D3EFF          bsr.a   sub_FFF5DF48  ; XREF OUT: 0xFFF5DF48:sub_FFF5DF48
  FFF6A0DF  F86424            mov.b   #24h, [r6] ; '$'
  FFF6A0E2  2E1E              bra.b   loc_FFF6A100  ; XREF OUT: 0xFFF6A100:loc_FFF6A100
loc_FFF6A0E4:
  ; XREF IN: 0xFFF6A036(Code_Near_Jump)
  FFF6A0E4  EF01              mov.l   sp, r1
  FFF6A0E6  059741FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF6A0EA  6101              cmp     #0, r1
  FFF6A0EC  16                beq.s   loc_FFF6A0F2  ; XREF OUT: 0xFFF6A0F2:loc_FFF6A0F2
  FFF6A0ED  7501FF            cmp     #-1, r1
  FFF6A0F0  2110              bne.b   loc_FFF6A100  ; XREF OUT: 0xFFF6A100:loc_FFF6A100
loc_FFF6A0F2:
  ; XREF IN: 0xFFF6A0EC(Code_Near_Jump)
  FFF6A0F2  F86400            mov.b   #0, [r6]
  FFF6A0F5  05E62EFF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6A0F9  05DCEAFF          bsr.a   sub_FFF68BD5  ; XREF OUT: 0xFFF68BD5:sub_FFF68BD5
  FFF6A0FD  390B1D            bsr.w   sub_FFF6BE08  ; XREF OUT: 0xFFF6BE08:sub_FFF6BE08
loc_FFF6A100:
  ; XREF IN: 0xFFF6A039(Code_Near_Jump), 0xFFF6A050(Code_Near_Jump), 0xFFF6A059(Code_Near_Jump), 0xFFF6A073(Code_Near_Jump), 0xFFF6A082(Code_Near_Jump), 0xFFF6A08F(Code_Near_Jump), 0xFFF6A097(Code_Near_Jump), 0xFFF6A0E2(Code_Near_Jump), ... (+1)
  FFF6A100  5861              movu.b  [r6], r1
  FFF6A102  3F6602            rtsd    #8, r6-r6
