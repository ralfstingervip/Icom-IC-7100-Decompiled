; ============================================================================
; Function: sub_FFF180A2
; Address:  0xFFF180A2 - 0xFFF1811E (size=124 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B8AC (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1B9F6 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF180A2:
  ; XREF IN: 0xFFF1B8AC(Code_Near_Call), 0xFFF1B9F6(Code_Near_Call)
  FFF180A2  7EA6              push.l  r6
  FFF180A4  6606              mov.l   #0, r6
  FFF180A6  7361E0FB01        add     #1FBE0h, r6, r1
  FFF180AB  FB2232AA0000      mov.l   #byte_AA32, r2  ; XREF OUT: 0x0000AA32:byte_AA32
  FFF180B1  4361              sub     r6, r1
  FFF180B3  6613              mov.l   #1, r3
  FFF180B5  05F9F4FF          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF180B9  FB4232AA0000      mov.l   #byte_AA32, r4  ; XREF OUT: 0x0000AA32:byte_AA32
  FFF180BF  5845              movu.b  [r4], r5
  FFF180C1  FB32FFA80000      mov.l   #byte_A8FF, r3  ; XREF OUT: 0x0000A8FF:byte_A8FF
  FFF180C7  EF54              mov.l   r5, r4
  FFF180C9  C335              mov.b   r5, [r3]
  FFF180CB  6185              cmp     #8, r5
  FFF180CD  2906              blt.b   loc_FFF180D3  ; XREF OUT: 0xFFF180D3:loc_FFF180D3
  FFF180CF  6604              mov.l   #0, r4
  FFF180D1  C334              mov.b   r4, [r3]
loc_FFF180D3:
  ; XREF IN: 0xFFF180CD(Code_Near_Jump)
  FFF180D3  5B45              movu.b  r4, r5
  FFF180D5  7615A000          mul     #0A0h, r5
  FFF180D9  736180DE01        add     #1DE80h, r6, r1
  FFF180DE  FB2200A90000      mov.l   #byte_A900, r2  ; XREF OUT: 0x0000A900:byte_A900
  FFF180E4  4B51              add     r5, r1
  FFF180E6  754399            mov.l   #-67h, r3
  FFF180E9  05C5F4FF          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF180ED  FB2200A90000      mov.l   #byte_A900, r2  ; XREF OUT: 0x0000A900:byte_A900
  FFF180F3  FB1299A90000      mov.l   #byte_A999, r1  ; XREF OUT: 0x0000A999:byte_A999
  FFF180F9  754399            mov.l   #-67h, r3
  FFF180FC  7F8F              smovf
  FFF180FE  FB2200A90000      mov.l   #byte_A900, r2  ; XREF OUT: 0x0000A900:byte_A900
  FFF18104  FB12BED30000      mov.l   #byte_D3BE, r1  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF1810A  754397            mov.l   #-69h, r3
  FFF1810D  7F8F              smovf
  FFF1810F  6605              mov.l   #0, r5
  FFF18111  FB42D82C0000      mov.l   #byte_2CD8, r4  ; XREF OUT: 0x00002CD8:byte_2CD8
  FFF18117  D345              mov.w   r5, [r4]
  FFF18119  80C5              mov.b   r5, 2[r4]
  FFF1811B  3F6601            rtsd    #4, r6-r6
