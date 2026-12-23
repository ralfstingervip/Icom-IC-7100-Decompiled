; ============================================================================
; Function: sub_FFF2D46A
; Address:  0xFFF2D46A - 0xFFF2D4DC (size=114 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF2D037 (sub_FFF2D037) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF13F93 (sub_FFF13F93) [Code_Near_Call]
; ============================================================================

sub_FFF2D46A:
  ; XREF IN: 0xFFF85CB0(Data_Offset)
  FFF2D46A  6E68              pushm   r6-r8
  FFF2D46C  EF16              mov.l   r1, r6
  FFF2D46E  FB72B7C00000      mov.l   #byte_C0B7, r7  ; XREF OUT: 0x0000C0B7:byte_C0B7
  FFF2D474  EF28              mov.l   r2, r8
  FFF2D476  EF71              mov.l   r7, r1
  FFF2D478  754318            mov.l   #18h, r3
  FFF2D47B  EF62              mov.l   r6, r2
  FFF2D47D  057EE104          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2D481  6101              cmp     #0, r1
  FFF2D483  201D              beq.b   loc_FFF2D4A0  ; XREF OUT: 0xFFF2D4A0:loc_FFF2D4A0
  FFF2D485  EF71              mov.l   r7, r1
  FFF2D487  754318            mov.l   #18h, r3
  FFF2D48A  EF62              mov.l   r6, r2
  FFF2D48C  7F8F              smovf
  FFF2D48E  EF71              mov.l   r7, r1
  FFF2D490  7544FF            mov.l   #-1, r4
  FFF2D493  754320            mov.l   #20h, r3 ; ' '
  FFF2D496  754218            mov.l   #18h, r2
  FFF2D499  05BAABFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2D49D  399AFB            bsr.w   sub_FFF2D037  ; XREF OUT: 0xFFF2D037:sub_FFF2D037
loc_FFF2D4A0:
  ; XREF IN: 0xFFF2D483(Code_Near_Jump)
  FFF2D4A0  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2D4A6  F9443D11          mov.b   #11h, 3Dh[r4]
  FFF2D4AA  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2D4B0  B34D              movu.b  0Dh[r4], r5
  FFF2D4B2  6105              cmp     #0, r5
  FFF2D4B4  2120              bne.b   loc_FFF2D4D4  ; XREF OUT: 0xFFF2D4D4:loc_FFF2D4D4
  FFF2D4B6  05F46001          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF2D4BA  6101              cmp     #0, r1
  FFF2D4BC  2118              bne.b   loc_FFF2D4D4  ; XREF OUT: 0xFFF2D4D4:loc_FFF2D4D4
  FFF2D4BE  6601              mov.l   #0, r1
  FFF2D4C0  05D36AFE          bsr.a   sub_FFF13F93  ; XREF OUT: 0xFFF13F93:sub_FFF13F93
  FFF2D4C4  6111              cmp     #1, r1
  FFF2D4C6  1E                bne.s   loc_FFF2D4CC  ; XREF OUT: 0xFFF2D4CC:loc_FFF2D4CC
  FFF2D4C7  F88401            mov.b   #1, [r8]
  FFF2D4CA  2E0D              bra.b   loc_FFF2D4D7  ; XREF OUT: 0xFFF2D4D7:loc_FFF2D4D7
loc_FFF2D4CC:
  ; XREF IN: 0xFFF2D4C6(Code_Near_Jump)
  FFF2D4CC  F88402            mov.b   #2, [r8]
  FFF2D4CF  6601              mov.l   #0, r1
  FFF2D4D1  3F6803            rtsd    #0Ch, r6-r8
loc_FFF2D4D4:
  ; XREF IN: 0xFFF2D4B4(Code_Near_Jump), 0xFFF2D4BC(Code_Near_Jump)
  FFF2D4D4  F88402            mov.b   #2, [r8]
loc_FFF2D4D7:
  ; XREF IN: 0xFFF2D4CA(Code_Near_Jump)
  FFF2D4D7  6611              mov.l   #1, r1
  FFF2D4D9  3F6803            rtsd    #0Ch, r6-r8
