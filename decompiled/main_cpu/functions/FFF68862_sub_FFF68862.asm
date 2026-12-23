; ============================================================================
; Function: sub_FFF68862
; Address:  0xFFF68862 - 0xFFF688F6 (size=148 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF22E8C (sub_FFF22E84) [Code_Near_Call]
;   <- 0xFFF22E95 (sub_FFF22E93) [Code_Near_Call]
;   <- 0xFFF22EA4 (sub_FFF22E9C) [Code_Near_Call]
;   <- 0xFFF22EB0 (sub_FFF22EAE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF68862:
  ; XREF IN: 0xFFF22E8C(Code_Near_Call), 0xFFF22E95(Code_Near_Call)
  FFF68862  FB42471C0100      mov.l   #byte_11C47, r4  ; XREF OUT: 0x00011C47:byte_11C47
  FFF68868  FB52461C0100      mov.l   #byte_11C46, r5  ; XREF OUT: 0x00011C46:byte_11C46
  FFF6886E  F84400            mov.b   #0, [r4]
  FFF68871  C351              mov.b   r1, [r5]
  FFF68873  2E13              bra.b   loc_FFF68886  ; XREF OUT: 0xFFF68886:loc_FFF68886
loc_FFF68875:
  ; XREF IN: 0xFFF22EA4(Code_Near_Call), 0xFFF22EB0(Code_Near_Call)
  FFF68875  FB42471C0100      mov.l   #byte_11C47, r4  ; XREF OUT: 0x00011C47:byte_11C47
  FFF6887B  FB52461C0100      mov.l   #byte_11C46, r5  ; XREF OUT: 0x00011C46:byte_11C46
  FFF68881  F84401            mov.b   #1, [r4]
  FFF68884  C351              mov.b   r1, [r5]
loc_FFF68886:
  ; XREF IN: 0xFFF68873(Code_Near_Jump)
  FFF68886  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6888C  B34D              movu.b  0Dh[r4], r5
  FFF6888E  6105              cmp     #0, r5
  FFF68890  2163              bne.b   loc_FFF688F3  ; XREF OUT: 0xFFF688F3:loc_FFF688F3
  FFF68892  0518ADFD          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF68896  6101              cmp     #0, r1
  FFF68898  215B              bne.b   loc_FFF688F3  ; XREF OUT: 0xFFF688F3:loc_FFF688F3
  FFF6889A  FB4287DA0000      mov.l   #byte_DA87, r4  ; XREF OUT: 0x0000DA87:byte_DA87
  FFF688A0  5845              movu.b  [r4], r5
  FFF688A2  6125              cmp     #2, r5
  FFF688A4  204F              beq.b   loc_FFF688F3  ; XREF OUT: 0xFFF688F3:loc_FFF688F3
  FFF688A6  FB52E6E90000      mov.l   #byte_E9E6, r5  ; XREF OUT: 0x0000E9E6:byte_E9E6
  FFF688AC  F457              btst    #7, [r5].b
  FFF688AE  2145              bne.b   loc_FFF688F3  ; XREF OUT: 0xFFF688F3:loc_FFF688F3
  FFF688B0  FB52461C0100      mov.l   #byte_11C46, r5  ; XREF OUT: 0x00011C46:byte_11C46
  FFF688B6  5853              movu.b  [r5], r3
  FFF688B8  FB424A1C0100      mov.l   #byte_11C4A, r4  ; XREF OUT: 0x00011C4A:byte_11C4A
  FFF688BE  FEC345            movu.b  [r3, r4], r5
  FFF688C1  6105              cmp     #0, r5
  FFF688C3  2130              bne.b   loc_FFF688F3  ; XREF OUT: 0xFFF688F3:loc_FFF688F3
  FFF688C5  FB4212370000      mov.l   #byte_3712, r4  ; XREF OUT: 0x00003712:byte_3712
  FFF688CB  F84500            mov.w   #0, [r4]
  FFF688CE  6615              mov.l   #1, r5
  FFF688D0  FB42481C0100      mov.l   #byte_11C48, r4  ; XREF OUT: 0x00011C48:byte_11C48
  FFF688D6  C345              mov.b   r5, [r4]
  FFF688D8  FB42561C0100      mov.l   #byte_11C56, r4  ; XREF OUT: 0x00011C56:byte_11C56
  FFF688DE  C345              mov.b   r5, [r4]
  FFF688E0  FB22F8D50000      mov.l   #byte_D5F8, r2  ; XREF OUT: 0x0000D5F8:byte_D5F8
  FFF688E6  FB124F1C0100      mov.l   #byte_11C4F, r1  ; XREF OUT: 0x00011C4F:byte_11C4F
  FFF688EC  6673              mov.l   #7, r3
  FFF688EE  7F8F              smovf
  FFF688F0  6611              mov.l   #1, r1
  FFF688F2  02                rts
loc_FFF688F3:
  ; XREF IN: 0xFFF68890(Code_Near_Jump), 0xFFF68898(Code_Near_Jump), 0xFFF688A4(Code_Near_Jump), 0xFFF688AE(Code_Near_Jump), 0xFFF688C3(Code_Near_Jump)
  FFF688F3  6621              mov.l   #2, r1
  FFF688F5  02                rts
