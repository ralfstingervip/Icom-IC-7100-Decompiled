; ============================================================================
; Function: sub_FFF3799D
; Address:  0xFFF3799D - 0xFFF37A08 (size=107 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF37A74 (sub_FFF37A08) [Code_Near_Call]
;   <- 0xFFF37AB8 (sub_FFF37A7E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF29B8A (sub_FFF29B8A) [Code_Near_Call]
; ============================================================================

sub_FFF3799D:
  ; XREF IN: 0xFFF37A74(Code_Near_Call), 0xFFF37AB8(Code_Near_Call)
  FFF3799D  7EA6              push.l  r6
  FFF3799F  5B11              movu.b  r1, r1
  FFF379A1  6606              mov.l   #0, r6
  FFF379A3  755112            cmp     #12h, r1
  FFF379A6  2110              bne.b   loc_FFF379B6  ; XREF OUT: 0xFFF379B6:loc_FFF379B6
  FFF379A8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF379AE  B94D              movu.w  0Ah[r4], r5
  FFF379B0  6185              cmp     #8, r5
  FFF379B2  204F              beq.b   loc_FFF37A01  ; XREF OUT: 0xFFF37A01:loc_FFF37A01
  FFF379B4  2E4F              bra.b   loc_FFF37A03  ; XREF OUT: 0xFFF37A03:loc_FFF37A03
loc_FFF379B6:
  ; XREF IN: 0xFFF379A6(Code_Near_Jump)
  FFF379B6  75511D            cmp     #1Dh, r1
  FFF379B9  2110              bne.b   loc_FFF379C9  ; XREF OUT: 0xFFF379C9:loc_FFF379C9
  FFF379BB  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF379C1  B94D              movu.w  0Ah[r4], r5
  FFF379C3  6185              cmp     #8, r5
  FFF379C5  213C              bne.b   loc_FFF37A01  ; XREF OUT: 0xFFF37A01:loc_FFF37A01
  FFF379C7  2E3C              bra.b   loc_FFF37A03  ; XREF OUT: 0xFFF37A03:loc_FFF37A03
loc_FFF379C9:
  ; XREF IN: 0xFFF379B9(Code_Near_Jump)
  FFF379C9  755120            cmp     #20h, r1 ; ' '
  FFF379CC  2126              bne.b   loc_FFF379F2  ; XREF OUT: 0xFFF379F2:loc_FFF379F2
  FFF379CE  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF379D4  F5564A            btst    #6, 4Ah[r5].b
  FFF379D7  15                beq.s   loc_FFF379DC  ; XREF OUT: 0xFFF379DC:loc_FFF379DC
  FFF379D8  F457              btst    #7, [r5].b
  FFF379DA  2127              bne.b   loc_FFF37A01  ; XREF OUT: 0xFFF37A01:loc_FFF37A01
loc_FFF379DC:
  ; XREF IN: 0xFFF379D7(Code_Near_Jump)
  FFF379DC  F5574A            btst    #7, 4Ah[r5].b
  FFF379DF  11                beq.s   loc_FFF379E8  ; XREF OUT: 0xFFF379E8:loc_FFF379E8
  FFF379E0  05E8F3FF          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF379E4  6101              cmp     #0, r1
  FFF379E6  201B              beq.b   loc_FFF37A01  ; XREF OUT: 0xFFF37A01:loc_FFF37A01
loc_FFF379E8:
  ; XREF IN: 0xFFF379DF(Code_Near_Jump)
  FFF379E8  05C2BB00          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF379EC  6101              cmp     #0, r1
  FFF379EE  2113              bne.b   loc_FFF37A01  ; XREF OUT: 0xFFF37A01:loc_FFF37A01
  FFF379F0  2E13              bra.b   loc_FFF37A03  ; XREF OUT: 0xFFF37A03:loc_FFF37A03
loc_FFF379F2:
  ; XREF IN: 0xFFF379CC(Code_Near_Jump)
  FFF379F2  755113            cmp     #13h, r1
  FFF379F5  15                beq.s   loc_FFF379FA  ; XREF OUT: 0xFFF379FA:loc_FFF379FA
  FFF379F6  755123            cmp     #23h, r1 ; '#'
  FFF379F9  1A                bne.s   loc_FFF37A03  ; XREF OUT: 0xFFF37A03:loc_FFF37A03
loc_FFF379FA:
  ; XREF IN: 0xFFF379F5(Code_Near_Jump)
  FFF379FA  059021FF          bsr.a   sub_FFF29B8A  ; XREF OUT: 0xFFF29B8A:sub_FFF29B8A
  FFF379FE  6101              cmp     #0, r1
  FFF37A00  1B                bne.s   loc_FFF37A03  ; XREF OUT: 0xFFF37A03:loc_FFF37A03
loc_FFF37A01:
  ; XREF IN: 0xFFF379B2(Code_Near_Jump), 0xFFF379C5(Code_Near_Jump), 0xFFF379DA(Code_Near_Jump), 0xFFF379E6(Code_Near_Jump), 0xFFF379EE(Code_Near_Jump)
  FFF37A01  6616              mov.l   #1, r6
loc_FFF37A03:
  ; XREF IN: 0xFFF379B4(Code_Near_Jump), 0xFFF379C7(Code_Near_Jump), 0xFFF379F0(Code_Near_Jump), 0xFFF379F9(Code_Near_Jump), 0xFFF37A00(Code_Near_Jump)
  FFF37A03  EF61              mov.l   r6, r1
  FFF37A05  3F6601            rtsd    #4, r6-r6
