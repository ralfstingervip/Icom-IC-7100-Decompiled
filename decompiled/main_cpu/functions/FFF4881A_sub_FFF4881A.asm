; ============================================================================
; Function: sub_FFF4881A
; Address:  0xFFF4881A - 0xFFF488FE (size=228 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF544F1 (sub_FFF544D3) [Code_Near_Jump]
;   <- 0xFFF5452B (sub_FFF54525) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Jump]
; ============================================================================

sub_FFF4881A:
  ; XREF IN: 0xFFF544F1(Code_Near_Jump), 0xFFF5452B(Code_Near_Call)
  FFF4881A  7EA6              push.l  r6
  FFF4881C  05DBD4FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF48820  FB4200DD0000      mov.l   #byte_DD00, r4  ; XREF OUT: 0x0000DD00:byte_DD00
  FFF48826  FB62100B0000      mov.l   #byte_B10, r6  ; XREF OUT: 0x00000B10:byte_B10
  FFF4882C  F84400            mov.b   #0, [r4]
  FFF4882F  3C6331            mov.b   #31h, 3[r6] ; '1'
  FFF48832  FB1201DD0000      mov.l   #byte_DD01, r1  ; XREF OUT: 0x0000DD01:byte_DD01
  FFF48838  754313            mov.l   #13h, r3
  FFF4883B  754220            mov.l   #20h, r2 ; ' '
  FFF4883E  7F88              sstr.b
  FFF48840  FB1214DD0000      mov.l   #byte_DD14, r1  ; XREF OUT: 0x0000DD14:byte_DD14
  FFF48846  754313            mov.l   #13h, r3
  FFF48849  754220            mov.l   #20h, r2 ; ' '
  FFF4884C  7F88              sstr.b
  FFF4884E  FB123AE20000      mov.l   #byte_E23A, r1  ; XREF OUT: 0x0000E23A:byte_E23A
  FFF48854  6693              mov.l   #9, r3
  FFF48856  754220            mov.l   #20h, r2 ; ' '
  FFF48859  7F88              sstr.b
  FFF4885B  FB1243E20000      mov.l   #byte_E243, r1  ; XREF OUT: 0x0000E243:byte_E243
  FFF48861  66A3              mov.l   #0Ah, r3
  FFF48863  754220            mov.l   #20h, r2 ; ' '
  FFF48866  7F88              sstr.b
  FFF48868  FB52FFFFFF7F      mov.l   #7FFFFFFFh, r5
  FFF4886E  FB32FC0B0000      mov.l   #byte_BFC, r3  ; XREF OUT: 0x00000BFC:byte_BFC
  FFF48874  F96607FF          mov.l   #-1, 1Ch[r6]
  FFF48878  F96608FF          mov.l   #-1, 20h[r6]
  FFF4887C  A165              mov.l   r5, 10h[r6]
  FFF4887E  A16D              mov.l   r5, 14h[r6]
  FFF48880  A1E5              mov.l   r5, 18h[r6]
  FFF48882  A23D              mov.l   r5, 24h[r3]
  FFF48884  FB12140B0000      mov.l   #byte_B14, r1  ; XREF OUT: 0x00000B14:byte_B14
  FFF4888A  6663              mov.l   #6, r3
  FFF4888C  754220            mov.l   #20h, r2 ; ' '
  FFF4888F  7F88              sstr.b
  FFF48891  FB121A0B0000      mov.l   #byte_B1A, r1  ; XREF OUT: 0x00000B1A:byte_B1A
  FFF48897  6663              mov.l   #6, r3
  FFF48899  754220            mov.l   #20h, r2 ; ' '
  FFF4889C  7F88              sstr.b
  FFF4889E  FB120FE20000      mov.l   #byte_E20F, r1  ; XREF OUT: 0x0000E20F:byte_E20F
  FFF488A4  66C3              mov.l   #0Ch, r3
  FFF488A6  6602              mov.l   #0, r2
  FFF488A8  7F88              sstr.b
  FFF488AA  FB12D4380000      mov.l   #byte_38D4, r1  ; XREF OUT: 0x000038D4:byte_38D4
  FFF488B0  7543D8            mov.l   #-28h, r3
  FFF488B3  6602              mov.l   #0, r2
  FFF488B5  7F88              sstr.b
  FFF488B7  FB420EE20000      mov.l   #byte_E20E, r4  ; XREF OUT: 0x0000E20E:byte_E20E
  FFF488BD  F84401            mov.b   #1, [r4]
  FFF488C0  6605              mov.l   #0, r5
  FFF488C2  FB42A00B0000      mov.l   #byte_BA0, r4  ; XREF OUT: 0x00000BA0:byte_BA0
  FFF488C8  C345              mov.b   r5, [r4]
  FFF488CA  FB42A5E10000      mov.l   #byte_E1A5, r4  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF488D0  D365              mov.w   r5, [r6]
  FFF488D2  80E5              mov.b   r5, 2[r6]
  FFF488D4  5845              movu.b  [r4], r5
  FFF488D6  75255A            and     #5Ah, r5 ; 'Z'
  FFF488D9  C345              mov.b   r5, [r4]
  FFF488DB  FB4237E40000      mov.l   #byte_E437, r4  ; XREF OUT: 0x0000E437:byte_E437
  FFF488E1  F84400            mov.b   #0, [r4]
  FFF488E4  FB42AE390000      mov.l   #byte_39AE, r4  ; XREF OUT: 0x000039AE:byte_39AE
  FFF488EA  F14E12            bclr    #6, 12h[r4].b
  FFF488ED  F14D12            bclr    #5, 12h[r4].b
  FFF488F0  B4C5              movu.b  12h[r4], r5
  FFF488F2  7625E700          and     #0E7h, r5
  FFF488F6  84C5              mov.b   r5, 12h[r4]
  FFF488F8  7EB6              pop     r6
  FFF488FA  041AD4FE          bra.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
